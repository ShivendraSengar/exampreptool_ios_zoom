import 'dart:developer';

import 'package:exam_prep_tool/app/data/irepositry/ilogin_repo.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:get/get.dart';

class SettingsPageController extends GetxController {
  final count = 0.obs;

  final PrefUtils prefUtils = Get.find();
  final LoginRepo repositry = LoginRepoImpl();

  void deleteUser() async {
    final token = 'Bearer ${prefUtils.getToken()}';
    final userId = prefUtils.getID();

    try {
      final response =
          await repositry.deleteAccount(token, "65797f4ddbe871c5dce4b38b");

      if (response.data != null) {
        showToastMessage('SUCCESS', 'Account deleted successfully');

        // Navigate to the login screen after a delay
        Future.delayed(const Duration(seconds: 2), () {
          Get.back(); // close dialog
          Get.snackbar(
              "Deleted", response.data!.msg ?? "Account deleted successfully");
          Get.offAllNamed(Routes.LOGIN_SCREEN);
        });
      } else {
        print('Error: Response data is null');
        showToastMessage('ERROR', 'Something went wrong. Please try again.');
      }
    } catch (err) {
      log("Errorssss: $err");
      showToastMessage('ERROR', 'An error occurred. Please try again.');
      Get.offAllNamed(Routes.LOGIN_SCREEN);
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
