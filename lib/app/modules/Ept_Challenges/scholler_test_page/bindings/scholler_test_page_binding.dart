import 'package:get/get.dart';

import '../controllers/scholler_test_page_controller.dart';

class SchollerTestPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SchollerTestPageController>(
      () => SchollerTestPageController(),
    );
  }
}
