import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/views/all_testlist_show.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/views/attempted_test.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/views/not_attempted_test.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';

class WeeklyTest extends GetView<TestsearisController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.isTrue
          ? BuildShimmer(
              child: Column(children: List.generate(4, (_) => buildSkeltion())),
            )
          : LayoutBuilder(builder: (context, constraints) {
              bool isSmallScreen = constraints.maxWidth < 600;
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Obx(() {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      controller.selectedFilter.value == 'yes'
                                          ? Colors.blue // selected color
                                          : Colors.grey
                                              .shade300, // unselected color
                                ),
                                onPressed: () {
                                  controller.selectedFilter.value = 'yes';
                                  controller.filterTestSeries();
                                },
                                child: Text(
                                  "Attempted",
                                  style: TextStyle(
                                    color:
                                        controller.selectedFilter.value == 'yes'
                                            ? Colors.white
                                            : Colors.black,
                                  ),
                                ),
                              ),
                              18.widthBox,
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      controller.selectedFilter.value ==
                                              'notStarted'
                                          ? Colors.blue
                                          : Colors.grey.shade300,
                                ),
                                onPressed: () {
                                  controller.selectedFilter.value =
                                      'notStarted';
                                  controller.filterTestSeries();
                                },
                                child: Text(
                                  "Not Attempted",
                                  style: TextStyle(
                                    color: controller.selectedFilter.value ==
                                            'notStarted'
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ).paddingSymmetric(horizontal: 16, vertical: 10),
                    // Obx(() {
                    //   return controller.selectedFilter.value == "yes"
                    //       ? AttemptedTestGrid(isSmallScreen: isSmallScreen)
                    //       : NotAttemptedTestGrid(isSmallScreen: isSmallScreen);
                    // }),

                    // Obx(() => Text("Not${controller.notAttemptedCount}")),
                    // Obx(() => Text("Attempted${controller.attemptedCount}")),
                    // Obx(() => Text("All${controller.testSeries.length}")),
                    Obx(() {
                      if (controller.selectedFilter.value == 'yes') {
                        return AttemptedTestGrid(isSmallScreen: isSmallScreen);
                      } else if (controller.selectedFilter.value ==
                          'notStarted') {
                        return NotAttemptedTestGrid(
                            isSmallScreen: isSmallScreen);
                      } else {
                        // Mix Grid
                        return AllTestGrid(isSmallScreen: isSmallScreen);
                      }
                    }),
                  ],
                ),
              );
            });
    });
  }
}
