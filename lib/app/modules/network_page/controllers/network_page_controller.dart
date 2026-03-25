import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NetworkPageController extends GetxController {
  RxBool isConnected = true.obs;

  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    super.onInit();
    _checkInitialConnection();

    _connectivity.onConnectivityChanged.listen((result) async {
      await _verifyConnection();
    });
  }

  void _checkInitialConnection() async {
    await _verifyConnection();
  }

  Future<void> _verifyConnection() async {
    bool hasInternet = await _hasInternetAccess();

    if (isConnected.value != hasInternet) {
      isConnected.value = hasInternet;

      if (!hasInternet) {
        showToastMessage(
            "No Internet", "Please check your internet connection");
      }
      //  Get.defaultDialog(
      //    title: "🚫 No Internet",
      //    middleText: "Please check your internet connection.",
      //    backgroundColor: Get.theme.colorScheme.errorContainer,
      //    titleStyle: TextStyle(
      //      color: Get.theme.colorScheme.onErrorContainer,
      //      fontWeight: FontWeight.bold,
      //    ),
      //    middleTextStyle: TextStyle(
      //      color: Get.theme.colorScheme.onErrorContainer,
      //    ),
      //    confirm: ElevatedButton(
      //      onPressed: () => Get.back(),
      //      child: const Text("OK"),
      //    ),
      //    barrierDismissible:
      //        false, // optional: user can't dismiss by tapping outside
      //  );
      //}
    }
  }

  Future<bool> _hasInternetAccess() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
