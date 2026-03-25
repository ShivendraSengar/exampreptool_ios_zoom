import 'package:get/get.dart';

import '../controllers/previous_test_page_controller.dart';

class PreviousTestPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PreviousTestPageController>(
      () => PreviousTestPageController(),
    );
  }
}
