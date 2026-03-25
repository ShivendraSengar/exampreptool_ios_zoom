import 'package:exam_prep_tool/app/modules/test_series_home/views/practice_test_series.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/widgets/custom_alert_dialog.dart';

class AllTestGrid extends GetView<TestsearisController> {
  final bool isSmallScreen;
  const AllTestGrid({super.key, required this.isSmallScreen});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final allTests = controller.testSeries;

      if (allTests.isEmpty) {
        return CustomAlertBox(
          title: controller.testSeries.length.toString(),
          message: "",
          onOkPressed: () => controller.isVisible.value = false,
        );
      }

      return Container(
        margin: const EdgeInsets.only(bottom: 30),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isSmallScreen ? 1 : 3,
            crossAxisSpacing: 4,
            mainAxisSpacing: 20,
            childAspectRatio: isSmallScreen ? 3 / 1.5 : 3 / 1.2,
          ),
          itemCount: allTests.length,
          itemBuilder: (_, index) {
            final data = allTests[index];
            final isAttempted = data.attempted == 'yes';

            return TestCard(
              data: data,
              index: index,
              isAttempted: isAttempted,
              onTap: () {
                if (isAttempted) {
                  Get.toNamed(Routes.TESTSERIES_VALUE_ANALYSIS,
                      arguments: [index, data.id]);
                } else {
                  Get.toNamed(Routes.TESTSERIES_INSTRUCTION, arguments: data);
                }
              },
            );
          },
        ),
      );
    });
  }
}
