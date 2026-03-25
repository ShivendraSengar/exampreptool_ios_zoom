import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/user_update_response.dart';
import 'package:exam_prep_tool/app/data/params/user_update_params.dart';
import 'package:exam_prep_tool/app/data/params/verify_email_optparams.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/modules/new%20signup/email_signup_page/controllers/email_otop.dart';
import 'package:exam_prep_tool/app/modules/new%20signup/mobile_signupotp_page/controllers/mobile_signupotp_page_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class EmailSignupPageController extends GetxController {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController otpVerify = TextEditingController();

  final count = 0.obs;
  MobileSignupotpPageController? otpController;
  String? source;
  String? interestedCourse;
  final PrefUtils prefutils = Get.find();

  @override
  void onInit() {
    super.onInit();
    // print("Idd${otpController?.saveid.toString()}");
    // controller.otpController.saveid.toString()
    otpController = Get.find<MobileSignupotpPageController>();

    final args = Get.arguments as Map<String, dynamic>? ?? {};

    source = args['source'] ?? '';
    interestedCourse = args['intrestedCourse'] ?? '';
  }

  final LoginRepo repositry = LoginRepoImpl();
  RxBool isLoading = false.obs;
  String? googleEmail;

  Future otpSendMail() async {
    final url = Uri.parse("https://devapi.exampreptool.com/api/email/otp-send");

    final body = jsonEncode({
      "mobile": prefutils.getMobile(),
      "email": emailController.text.trim(),
    });

    final headers = {
      "Content-Type": "application/json",
      "Accept": "*/*", // 👈 IMPORTANT (text + json dono)
      "Authorization": "Bearer ${prefutils.getToken()}",
    };

    try {
      final response = await http.post(url, headers: headers, body: body);

      // ✅ Success (200–299)
      if (response.statusCode >= 200 && response.statusCode < 300) {
        _handleResponse(response.body);
      } else {
        // ❌ Error response
        _handleResponse(response.body, isError: true);
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Server error",
        snackPosition: SnackPosition.BOTTOM,
      );

      print("OTP Send Error: $e");
    }
  }

  void _handleResponse(String body, {bool isError = false}) {
    try {
      // 🔹 Try JSON first
      final mapData = jsonDecode(body);
      final userUpdateResponse = UserUpdateResponse.fromJson(mapData);

      Get.snackbar(
        isError ? "Error" : "Success",
        userUpdateResponse.msg ?? body,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (_) {
      // 🔹 Fallback to plain text
      Get.snackbar(
        isError ? "Error" : "Success",
        body,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  emailVerify() async {
    try {
      final param = UserUpdateparams()
        ..id = prefUtils.getID().toString()
        ..intrestedCourse = interestedCourse
        ..source = source
        ..name = nameController.text.trim()
        ..email = emailController.text.trim();

      final response = await repositry.updateEmail(
          'Bearer ${prefutils.getToken().toString()}', param);

      if (response.data != null) {
        showToastMessage("Success", response.data!.msg.toString());

        // Token save
        // prefUtils.saveToken(response.data?.data?.token ?? "");

        // Navigate to home
        Get.toNamed(
          Routes.MOBILE_SIGNUPOTP_PAGE,
          arguments: {
            'otpType': OtpType.email, // ✅ MUST
            'value': emailController.text, // ✅ SAME KEY AS CONTROLLER
          },
        );

        showOtpDialog();

        // Get.toNamed(Routes.MOBILE_SIGNUPOTP_PAGE, arguments: emailController);
      } else {
        showToastMessage("Error", "Invalid OTP");
      }
    } catch (e) {
      print("Verify OTP Error: $e");
    }
  }

  verifyOtp() async {
    try {
      final param = VerifyEmailOtpParams()
        ..email = emailController.text.trim()
        ..otp = otpVerify.text.trim();

      final response = await repositry.verifyEmailOtp(
          'Bearer ${prefutils.getToken().toString()}', param);

      if (response.data != null) {
        showToastMessage("Success", "OTP Verified");

        // Token save
        prefUtils.saveToken(response.data!.userData!.token ?? "");

        // Navigate to home
        Get.toNamed(Routes.HOME, arguments: [emailController.text]);
      } else {
        showToastMessage("Error", "Invalid OTP");
      }
    } catch (e) {
      print("Verify OTP Error: $e");
    }
  }

  void showOtpDialog() {
    Get.dialog(
      OtpPopup(
        email: emailController.text.trim(),
        onVerify: (otp) async {
          otpVerify.text = otp;

          await verifyOtp(); // पहले API run होने दो

          // API के बाद clean करो
          otpVerify.clear();
          emailController.clear();
        },
      ),
    );
  }
}
