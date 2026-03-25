// ignore_for_file: unnecessary_overrides

import 'dart:developer';

import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
import 'package:exam_prep_tool/app/data/params/generate_otp_params.dart';
import 'package:exam_prep_tool/app/data/params/google_verify_params.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/modules/new%20signup/mobile_signupotp_page/controllers/mobile_signupotp_page_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class MobileSignupPageController extends GetxController {
  final TextEditingController mobilenumController = TextEditingController();
  final TextEditingController email = TextEditingController();

  final count = 0.obs;

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );
  Future<void> googleSignup() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return;

      //  Save email for verify API
      googleEmail = googleUser.email;

      print("ID Token = ${(await googleUser.authentication).idToken}");
      print("Access Token = ${(await googleUser.authentication).accessToken}");
      print("Name: ${googleUser.displayName}");
      print("Email: ${googleUser.email}");
      print("Photo: ${googleUser.photoUrl}");

      //  Direct verify API call
      await googleUserVerify();
    } catch (e) {
      print("Error: $e");
    }
  }

  final LoginRepo repositry = LoginRepoImpl();
  RxBool isLoading = false.obs;
  String? googleEmail;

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

  signupmobile() async {
    try {
      final param = GenerateOtpParams()..mobile = mobilenumController.text;

      final response = await repositry.generateOtp(param);
      if (response.data != null) {
        showToastMessage('SUCESS', 'send mesggae succes');
        Get.toNamed(
          Routes.MOBILE_SIGNUPOTP_PAGE,
          arguments: {
            'otpType': OtpType.mobile, // ✅ MUST
            'value': mobilenumController.text, // ✅ SAME KEY AS CONTROLLER
          },
        );
        // Get.toNamed(
        //   Routes.MOBILE_SIGNUPOTP_PAGE,
        //   arguments: {
        //     'mobile': mobilenumController.text,
        //   },
        // );
      }
    } catch (err) {
      log("err${err}");
    }
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
