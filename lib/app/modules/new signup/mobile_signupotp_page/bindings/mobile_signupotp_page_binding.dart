import 'package:get/get.dart';

import '../controllers/mobile_signupotp_page_controller.dart';

class MobileSignupotpPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MobileSignupotpPageController>(
      () => MobileSignupotpPageController(),
    );
  }
}
