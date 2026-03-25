import 'package:exam_prep_tool/app/modules/new%20signup/mobile_signupotp_page/controllers/mobile_signupotp_page_controller.dart';
import 'package:get/get.dart';

import '../controllers/knowaboutept_page_controller.dart';

class KnowabouteptPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KnowabouteptPageController>(
      () => KnowabouteptPageController(),
    );
    Get.lazyPut(() => MobileSignupotpPageController());
  }
}
