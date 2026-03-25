import 'dart:developer';
import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
import 'package:exam_prep_tool/app/data/modal/login_response/data.dart';
import 'package:exam_prep_tool/app/data/params/google_verify_params.dart';
import 'package:exam_prep_tool/app/data/params/loginparams.dart';
import 'package:exam_prep_tool/app/data/params/mobile_login_params.dart';
import 'package:exam_prep_tool/app/data/params/mobile_num-params.dart';
// import 'package:exam_prep_tool/app/data/params/mobile_num_params.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/modules/login_screen/controllers/otp_alert_page.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/network_utils.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScreenController extends GetxController {
  RxBool isMobileLogin = true.obs;

  // Text Controllers
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  var isPasswordVisible = false.obs; // Observable to track password visibility
  TextEditingController verifyotp =
      TextEditingController(); // Email TextEditingController
  TextEditingController email = TextEditingController(
      // text: kDebugMode ? "arjuniitb2008@gmail.com" : "");
      text: kDebugMode ? "Arjuniitb2007@gmail.com" : "");

  TextEditingController password =
      // TextEditingController(
      // text: kDebugMode ? "zxcv1234@AAAAAA" : "");
      TextEditingController(text: kDebugMode ? "zxcv1234@AAAAAA" : "");
  final PrefUtils prefUtils = Get.find();
  final LoginRepo repositry = LoginRepoImpl();
  Data? logindata;
  // RxBool isPasswordVisible = true.obs;  // Observable for password visibility

  static const String authTokenKey = 'authToken';

  login() async {
    // // check internet Activityy
    // if (await checkBeforeApiCall()) {
    try {
      final param = Loginparams()
        ..email = email.text.trim()
        ..password = password.text.trim();

      final response = await repositry.auth(param);

      if (response.data != null) {
        showToastMessage('SUCCESS', 'send message success');
        logindata = response.data?.data ?? Data();
        final token = response.data?.data?.token ?? '';
        prefUtils.saveToken(response.data?.data?.token ?? '');
        prefUtils.saveId(response.data?.data?.id ?? '');
        prefUtils.saveMobile(response.data?.data?.mobile ?? '');
        prefUtils.savereferralcode(response.data?.data?.referral ?? '');

        //prefUtils.saveGuetLogin( ?? '');
        // Save the token using shared_preferences
        //saveTokenToSharedPreferences(token);

        Get.toNamed(Routes.HOME, arguments: [email.text]);

        print("Mobile number${response.data?.data?.mobile}");
        print(response.data?.data?.email);
        print("token: ${response.data?.data?.token}");
        print("token: ${token.toString()}");
      } else if (response.data == 400) {
        // Handle client error
        print("Client error");
      } else if (response.data == 401) {
        Get.toNamed(Routes.UN_AUTHORIZED_PERSON);
        print("Server error");
      } else {
        //
        print("Unexpected status code: ${response.data}");
      }
      //else if (response.data == null) {
      //  showToastMessage('Password not match', 'wrong password');
      //} else {
      //  showToastMessage('EMPTY RESPONSE', 'No data received from the server');

      //  Get.toNamed(Routes.UN_AUTHORIZED_PERSON);
      //}
      //
    } catch (err) {
      //Get.toNamed(Routes.UN_AUTHORIZED_PERSON);
      log("errww $err");
      // }
      // }
    }
  }

  mobilelogin() async {
    try {
      final param = MobileNumberParams()..mobile = mobileController.text.trim();
      final response = await repositry.mobileauth(param);

      if (response.data != null) {
        showToastMessage('SUCCESS', 'OTP sent successfully');

        // ❗ यहाँ सिर्फ OTP Dialog खोले
        showOtpDialog();
      } else if (response.data == 400) {
        print("Client error");
      } else if (response.data == 401) {
        Get.toNamed(Routes.UN_AUTHORIZED_PERSON);
      } else {
        print("Unexpected status code: ${response.data}");
      }
    } catch (err) {
      log("errww $err");
    }
  }

  verifyOtp() async {
    try {
      final param = MobileLoginParams()
        ..mobile = mobileController.text.trim()
        ..otp = verifyotp.text.trim();

      final response = await repositry.mobilelogin(param);

      if (response.data != null) {
        showToastMessage("Success", "OTP Verified");

        // Token save
        prefUtils.saveToken(response.data?.data?.token ?? "");

        // Navigate to home
        Get.toNamed(Routes.HOME, arguments: [email.text]);
      } else {
        showToastMessage("Error", "Invalid OTP");
      }
    } catch (e) {
      print("Verify OTP Error: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
  }

  void showOtpDialog() {
    Get.dialog(
      OtpPopup(
        mobile: mobileController.text.trim(),
        onVerify: (otp) async {
          verifyotp.text = otp;

          await verifyOtp(); // पहले API run होने दो

          // API के बाद clean करो
          verifyotp.clear();
          mobileController.clear();
        },
        email: '',
      ),
    );
  }

  String? googleEmail;

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );
  //////////////////////////////////Login with google
  ///

  Future<void> googleLogin() async {
    try {
      final GoogleSignInAccount? user = await _googleSignIn.signIn();

      if (user == null) {
        print("Login Cancelled");
        return;
      }
      googleEmail = user.email.toString();
      googleUserVerify();

      print("Name: ${user.displayName}");
      print("Email: ${user.email}");
      print("Photo: ${user.photoUrl}");
    } catch (e) {
      print("Google Login Error: $e");
    }
  }

  googleUserVerify() async {
    try {
      final param = GoogleVerifyParams()..email = googleEmail;

      final response = await repositry.googleemailverify(param);

      if (response.data != null) {
        showToastMessage("Success", " Verified ");

        // Token save
        prefUtils.saveToken(response.data?.data?.token ?? "");

        // Navigate to home
        Get.toNamed(Routes.HOME, arguments: [email.text]);
      } else {
        showToastMessage("Error", "Invalid OTP");
      }
    } catch (e) {
      print("Verify OTP Error: $e");
    }
  }

  // ////////////////////////////////////google Logout
  Future<void> googleLogout() async {
    try {
      await _googleSignIn.signOut();
      print("User Logged out");
    } catch (e) {
      print("Logout Error: $e");
    }
  }
}
