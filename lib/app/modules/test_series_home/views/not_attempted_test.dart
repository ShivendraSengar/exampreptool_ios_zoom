import 'package:exam_prep_tool/app/modules/test_series_home/views/practice_test_series.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';

class NotAttemptedTestGrid extends GetView<TestsearisController> {
  final bool isSmallScreen;
  const NotAttemptedTestGrid({super.key, required this.isSmallScreen});

  @override
  Widget build(BuildContext context) {
    final notAttemptedTests = controller.filteredTestSeries
        .where((test) => test.attempted == 'notStarted')
        .toList();

// Not Attemtd
    return Container(
      margin: EdgeInsets.only(bottom: 60),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isSmallScreen ? 1 : 3,
          crossAxisSpacing: 4,
          mainAxisSpacing: 20,
          childAspectRatio: isSmallScreen ? 3 / 1.5 : 3 / 1.2,
        ),
        itemCount: notAttemptedTests.length,
        itemBuilder: (_, index) {
          final data = notAttemptedTests[index];
          return TestCard(
            data: data,
            index: index,
            isAttempted: false,
            onTap: () {
              bool isStarted = controller.testStates[index] ?? false;
              controller.updateTestState(index, !isStarted);
              Get.toNamed(Routes.TESTSERIES_INSTRUCTION, arguments: data);
              // Get.toNamed(
              //   isStarted
              //       ? Routes.TESTSERIES_VALUE_ANALYSIS
              //       : Routes.TESTSERIES_INSTRUCTION,
              //   // arguments: data,
              // );
            },
          );
        },
      ),
    );
  }
}
