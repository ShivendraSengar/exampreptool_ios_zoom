import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/modules/testseries_mcq/controllers/testseries_mcq_controller.dart';
import 'package:exam_prep_tool/app/modules/testseries_value_analysis/controllers/testseries_view_analysis_controller.dart';
import 'package:get/get.dart';

class TestsearisBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TestsearisController>(
      () => TestsearisController(),
    );
    Get.lazyPut<TestseriesMcqController>(
      () => TestseriesMcqController(),
    );
    Get.lazyPut<TestseriesViewAnlysisController>(
      () => TestseriesViewAnlysisController(),
    );
  }
}
