import 'package:get/get.dart';

class KnowabouteptPageController extends GetxController {
  var selectedItem = ''.obs; // Default
  final selectedValues = [
    'Facebook',
    'Youtube',
    "Linkedin",
    "Telegram",
    "Whatsapp",
    "Google",
    "Friends",
    "Others",
  ];
  var selectedItem1 = ''.obs; // Default
  final interestedCourses = [
    'Full Course',
    'Practice Course',
    "Test Series",
    "Free Resources",
    "Trail Course",
    "Mentorship Course",
    "Others",
  ];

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
