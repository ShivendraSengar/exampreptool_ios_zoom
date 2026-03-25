import 'package:get/get.dart';

import '../controllers/get_analysis_page_controller.dart';

class GetAnalysisPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GetAnalysisPageController>(
      () => GetAnalysisPageController(),
    );
  }
}
