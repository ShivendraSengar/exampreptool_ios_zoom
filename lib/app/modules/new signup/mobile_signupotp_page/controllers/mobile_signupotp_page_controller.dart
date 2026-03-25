// import 'dart:developer';

// import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
// import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_otp_verify.dart';
// import 'package:exam_prep_tool/app/data/params/mobile_otp_verfyparams.dart';
// import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
// import 'package:exam_prep_tool/app/routes/app_pages.dart';
// import 'package:exam_prep_tool/app/utils/utils.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class MobileSignupotpPageController extends GetxController {
//   final LoginRepo repository = LoginRepoImpl();

//   RxBool isLoading = false.obs;

//   late String mobileNumber;
//   UserData? otpdata;

//   /// 6 digit OTP controllers
//   final List<TextEditingController> controllers =
//       List.generate(6, (_) => TextEditingController());

//   final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

//   @override
//   void onInit() {
//     super.onInit();

//     final args = Get.arguments;

//     if (args is Map && args['mobile'] != null) {
//       mobileNumber = args['mobile'].toString();
//     } else {
//       mobileNumber = '';
//       showToastMessage('Error', 'Mobile number missing');
//       Future.delayed(Duration.zero, () {
//         Get.back();
//       });
//     }
//   }

//   /// Auto focus change
//   void onChanged(String value, int index) {
//     if (value.isNotEmpty && index < 5) {
//       focusNodes[index + 1].requestFocus();
//     } else if (value.isEmpty && index > 0) {
//       focusNodes[index - 1].requestFocus();
//     }
//   }

//   /// Collect OTP
//   String getOtp() {
//     return controllers.map((c) => c.text).join();
//   }

//   RxString saveid = "".obs;

//   /// VERIFY OTP API
//   Future verifyMobileOtp() async {
//     final otp = getOtp();

//     if (otp.length != 6) {
//       showToastMessage('Error', 'Please enter valid OTP');
//       return;
//     }

//     try {
//       isLoading.value = true;

//       final param = MobileOtpVerifyParams()
//         ..mobile = mobileNumber
//         ..otp = otp;
//       final response = await repository.mobileotpverify(param);
//       if (response.data != null) {
//         showToastMessage('Success', 'OTP Verified');
//         saveid.value = response.data!.userData!.id.toString();
//         otpdata = response.data?.userData ?? UserData();
//         final token = response.data?.userData?.token ?? '';
//         prefUtils.saveToken(response.data?.userData?.token ?? '');
//         prefUtils.saveId(response.data?.userData?.id ?? '');
//         prefUtils.saveMobile(response.data?.userData?.mobile ?? '');
//         prefUtils.savereferralcode(response.data?.userData?.referral ?? '');

//         Get.toNamed(Routes.KNOWABUOTEPY_PAGE);
//         print("Mobile number${response.data?.userData?.mobile}");
//         print(response.data?.userData?.email);
//         print("token: ${response.data?.userData?.token}");
//         print("token: ${token.toString()}");
//       }
//     } catch (e) {
//       log("OTP verify error: $e");
//       showToastMessage('Error', 'OTP verification failed');
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     for (final c in controllers) {
//       c.dispose();
//     }
//     for (final f in focusNodes) {
//       f.dispose();
//     }
//     super.onClose();
//   }
// }

import 'dart:developer';
import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_otp_verify.dart';
import 'package:exam_prep_tool/app/data/params/mobile_otp_verfyparams.dart';
import 'package:exam_prep_tool/app/data/params/regenerate_otp_params.dart';
import 'package:exam_prep_tool/app/data/params/verify_email_optparams.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'dart:developer';
import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_otp_verify.dart';
import 'package:exam_prep_tool/app/data/params/mobile_otp_verfyparams.dart';
import 'package:exam_prep_tool/app/data/params/verify_email_optparams.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum OtpType { mobile, email }

class MobileSignupotpPageController extends GetxController {
  final LoginRepo repository = LoginRepoImpl();
  RxBool isLoading = false.obs;

  late OtpType otpType;
  late String contactValue; // mobile OR email
  UserData? otpdata;

  /// OTP controllers
  final List<TextEditingController> controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  RxInt resendSeconds = 30.obs;
  Timer? _timer;

  RxBool canResend = false.obs;

  @override
  void onInit() {
    super.onInit();
    log("ARGS => ${Get.arguments}");

    final args = Get.arguments as Map<String, dynamic>;

    otpType = args['otpType'];
    contactValue = args['value'].toString();

    // if (args == null || args['otpType'] == null || args['value'] == null) {
    //   showToastMessage('Error', 'OTP data missing');
    //   Get.back();
    //   return;
    // }

    // otpType = args['otpType'];
    // contactValue = args['value'].toString();

    startResendTimer();
  }

  /// Auto focus change
  void onChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  String getOtp() => controllers.map((c) => c.text).join();

  /// VERIFY OTP
  Future<void> verifyOtp() async {
    final otp = getOtp();
    if (otp.length != 6) {
      showToastMessage("Error", "Please enter valid OTP");
      return;
    }

    try {
      isLoading.value = true;

      if (otpType == OtpType.mobile) {
        final param = MobileOtpVerifyParams()
          ..mobile = contactValue
          ..otp = otp;

        final response = await repository.mobileotpverify(param);

        if (response.data != null) {
          _onOtpVerified(response.data!.userData!);
        } else {
          showToastMessage("Error", "Invalid OTP");
        }
      } else {
        final param = VerifyEmailOtpParams()
          ..email = contactValue
          ..otp = otp;

        final response = await repository.verifyEmailOtp(
            'Bearer ${prefUtils.getToken()}', param);

        if (response.data != null) {
          showToastMessage("Success", "Email OTP Verified");
          clearOtp();
          Get.offAllNamed(Routes.HOME, arguments: [contactValue]);
        } else {
          showToastMessage("Error", "Invalid OTP");
        }
      }
    } catch (e) {
      log("OTP verify error: $e");
      showToastMessage("Error", "OTP verification failed");
    } finally {
      isLoading.value = false;
    }
  }

  /// RegenerateOtp
  Future<void> regenerateOtp() async {
    try {
      isLoading.value = true;

      final param = RegenerateOtpParams()..mobile = contactValue;

      final response = await repository.regenerateOtp(param);

      if (response.data != null) {
        showToastMessage("Sucess", "${response.data!.msg}");
      } else {
        showToastMessage("Error", "Invalid OTP");
      }
    } catch (e) {
      log("OTP verify error: $e");
      showToastMessage("Error", "OTP verification failed");
    } finally {
      isLoading.value = false;
    }
  }

  void _onOtpVerified(UserData userData) {
    otpdata = userData;
    prefUtils.saveToken(userData.token ?? '');
    prefUtils.saveId(userData.id ?? '');
    prefUtils.saveMobile(userData.mobile ?? '');
    prefUtils.savereferralcode(userData.referral ?? '');

    showToastMessage('Success', 'OTP Verified');
    clearOtp();
    Get.offAllNamed(Routes.KNOWABOUTEPT_PAGE);
  }

  void clearOtp() {
    for (var c in controllers) c.clear();
  }

  void startResendTimer() {
    canResend.value = false;
    resendSeconds.value = 30;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value > 0) {
        resendSeconds.value--;
      } else {
        canResend.value = true;
        _timer?.cancel();
      }
    });
  }

  @override
  void onClose() {
    for (final c in controllers) c.dispose();
    for (final f in focusNodes) f.dispose();
    _timer?.cancel();
    super.onClose();
  }
}
