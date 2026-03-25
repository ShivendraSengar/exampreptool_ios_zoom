import 'package:get/get.dart';

import '../controllers/mobile_signup_page_controller.dart';

class MobileSignupPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MobileSignupPageController>(
      () => MobileSignupPageController(),
    );
  }
}
