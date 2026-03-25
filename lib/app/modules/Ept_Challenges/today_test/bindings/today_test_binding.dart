import 'package:get/get.dart';

import '../controllers/today_test_controller.dart';

class TodayTestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TodayTestController>(
      () => TodayTestController(),
    );
  }
}
