import 'package:exam_prep_tool/app/modules/test_series_home/views/practice_test_series.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/widgets/custom_alert_dialog.dart';

class AttemptedTestGrid extends GetView<TestsearisController> {
  final bool isSmallScreen;
  const AttemptedTestGrid({super.key, required this.isSmallScreen});

  @override
  Widget build(BuildContext context) {
    final attemptedTests = controller.filteredTestSeries
        .where((test) => test.attempted == 'yes')
        .toList();

    if (attemptedTests.isEmpty) {
      return CustomAlertBox(
        title: "No data found",
        message: "",
        onOkPressed: () => controller.isVisible.value = false,
      );
    }
// Attemptd test
    return Container(
      margin: EdgeInsets.only(bottom: 30),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isSmallScreen ? 1 : 3,
          crossAxisSpacing: 4,
          mainAxisSpacing: 20,
          childAspectRatio: isSmallScreen ? 3 / 1.5 : 3 / 1.2,
        ),
        itemCount: attemptedTests.length,
        itemBuilder: (_, index) {
          final data = attemptedTests[index];
          return TestCard(
            data: data,
            index: index,
            isAttempted: true,
            onTap: () => Get.toNamed(Routes.TESTSERIES_VALUE_ANALYSIS,
                arguments: [index, data.id]),
          );
        },
      ),
    );
  }
}
