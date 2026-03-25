import 'package:get/get.dart';

class DailyTestPageController extends GetxController {
  // Default selected value
  RxString selectedButton = "Today Test".obs;

  void selectButton(String value) {
    selectedButton.value = value;
  }

  final count = 0.obs;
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
