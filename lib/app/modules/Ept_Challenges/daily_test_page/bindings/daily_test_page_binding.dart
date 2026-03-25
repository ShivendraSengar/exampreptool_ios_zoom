import 'package:get/get.dart';

import '../controllers/daily_test_page_controller.dart';

class DailyTestPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DailyTestPageController>(
      () => DailyTestPageController(),
    );
  }
}
