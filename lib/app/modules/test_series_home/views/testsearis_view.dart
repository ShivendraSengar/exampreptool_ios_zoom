import 'dart:ui' as BorderType;

import 'package:dotted_border/dotted_border.dart';
import 'package:exam_prep_tool/app/data/modal/buycourses_modal.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/views/live_test_series.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/views/weekely_testSeries.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';
import '../controllers/testsearis_controller.dart';

class TestsearisView extends GetView<TestsearisController> {
  const TestsearisView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Check if the screen width is less than 600
          bool isSmallScreen = constraints.maxWidth < 600;

          return Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(gradient: lineargrdient),
            child: SafeArea(
              child: Scaffold(
                backgroundColor: Vx.white,
                appBar: buildAppbar(),
                body: Center(
                  child: Container(
                    height: 1900,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          5.heightBox,
                          // Image.asset(
                          //   Assets.images.testseriesImage.path,
                          //   height: 250,
                          //   width: double.infinity,
                          //   fit: BoxFit.fill,
                          // ),
                          16.heightBox,

                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20.0),
                            child: isSmallScreen
                                ? Column(
                                    children: [
                                      _buildCourseDropdown(),
                                      20.heightBox,
                                      _buildSubjectDropdown(),
                                    ],
                                  )
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      _buildCourseDropdown(),
                                      20.heightBox,
                                      _buildSubjectDropdown(),
                                    ],
                                  ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: DottedBorder(
                              options: RoundedRectDottedBorderOptions(
                                dashPattern: [10, 5],
                                strokeWidth: 2,
                                radius: Radius.circular(16),
                                color: Colors.deepOrange.shade500,
                                padding: EdgeInsets.all(16),
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Center(
                                    child: Text(
                                      'Warning:',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18.0,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8.0),
                                  Text(
                                    'Kindly refrain from engaging in any form of unauthorized actions like screen recording or screenshots unauthorized downloading as it may lead to legal complications.\n'
                                    'Don\'t share your account credentials to anyone because on every lecture screen your credentials will be there using those details. Legal action will be taken if any unauthorized action happened.',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.0,
                                    ),
                                    textAlign: TextAlign.justify,
                                  )
                                ],
                              ),
                            ),
                          ),

                          20.heightBox,

                          _buildTabBarWithOnTap(),
                          10.heightBox,

                          Container(
                            height: 700,
                            child: TabBarView(
                              controller: controller.tabController,
                              children: [
                                /////                          // Practice test
                                // const PracticeTestSeries(),
                                WeeklyTest(),
                                const LiveTestSeries()
                              ],
                            ),
                          ),
                          // 200.heightBox,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCourseDropdown() {
    return Container(
      height: 52,
      width: 350,
      decoration: BoxDecoration(
        color: HexColor("#F3FFFF"),
        borderRadius: const BorderRadius.all(Radius.circular(25)),
        border: Border.all(width: 1, color: Colors.grey),
      ),
      padding: const EdgeInsets.only(left: 18, right: 0),
      child: Obx(() {
        final filteredData = controller.userdetais
            .where((coursedetails) => coursedetails.active == "yes")
            .toList();

        // Auto-select if nothing selected
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (filteredData.isNotEmpty &&
              controller.seleectrdvalue.value == null) {
            final selectedCourse = filteredData[0];
            controller.seleectrdvalue.value = selectedCourse;

            controller.selectedid.value =
                selectedCourse.courseId!.id.toString();

            controller.subjectList.clear();
            controller.subjectList
                .addAll(selectedCourse.courseId!.exam!.subjects!.toList());

            // reset subject dropdown to "All"
            controller.seleectrdvalue1.value = "All";

            print("✅ Auto-selected Course ID: ${controller.selectedid.value}");
            controller.weeklytest();
          }
        });

        return DropdownButton<CourseSub>(
          hint: const Text("Choose Course"),
          dropdownColor: Colors.grey.shade300,
          isExpanded: true,
          underline: const SizedBox.shrink(),
          icon: Container(
            clipBehavior: Clip.antiAliasWithSaveLayer,
            alignment: Alignment.center,
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: buttonColor,
            ),
            child: const Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
              size: 28,
            ),
          ),
          value: controller.seleectrdvalue.value,
          items: List.generate(filteredData.length, (index) {
            final course = filteredData[index];
            return DropdownMenuItem<CourseSub>(
              value: course,
              child: Wrap(
                children: [
                  Text(
                    course.courseId!.title.toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                  ),
                  const Divider(
                    color: Colors.grey,
                    thickness: 1,
                    height: 8,
                  ),
                ],
              ),
            );
          }),
          selectedItemBuilder: (context) {
            return List.generate(filteredData.length, (index) {
              final course = filteredData[index];
              return Text(
                course.courseId!.title.toString(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ).centered();
            });
          },
          onChanged: (CourseSub? newVal) {
            if (newVal != null) {
              // ✅ clear + reset
              controller.subjectList.clear();
              controller.seleectrdvalue1.value = "All";

              controller.subjectList
                  .addAll(newVal.courseId!.exam!.subjects!.toList());

              controller.selectedid.value = newVal.courseId!.id.toString();
              controller.seleectrdvalue.value = newVal;

              print("✅ Selected Course ID: ${controller.selectedid.value}");
            }
          },
        );
      }),
    );
  }

  Widget _buildSubjectDropdown() {
    return Container(
      height: 52,
      width: 350,
      decoration: BoxDecoration(
        color: HexColor("#F3FFFF"),
        borderRadius: const BorderRadius.all(Radius.circular(25)),
        border: Border.all(width: 1, color: Colors.grey),
      ),
      padding: const EdgeInsets.only(left: 18, right: 0),
      child: Obx(() {
        // Add "All" as first option
        List<String> subjectListWithAll = ["All", ...controller.subjectList];

        // Default value if null/empty
        if (controller.seleectrdvalue1.value == null ||
            controller.seleectrdvalue1.value!.isEmpty) {
          controller.seleectrdvalue1.value = "All";
        }

        return DropdownButton<String>(
          hint: const Text("Choose Subject"),
          dropdownColor: Colors.grey.shade300,
          isExpanded: true,
          underline: const SizedBox.shrink(),
          icon: Container(
            clipBehavior: Clip.antiAliasWithSaveLayer,
            alignment: Alignment.center,
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: buttonColor,
            ),
            child: const Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
              size: 28,
            ),
          ),
          value: controller.seleectrdvalue1.value,
          items: List.generate(subjectListWithAll.length, (index) {
            final subject = subjectListWithAll[index];
            return DropdownMenuItem<String>(
              value: subject,
              child: Wrap(
                children: [
                  Text(
                    subject,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Divider(
                    color: Colors.grey,
                    thickness: 1,
                    height: 8,
                  ),
                ],
              ),
            );
          }),
          selectedItemBuilder: (context) {
            return List.generate(subjectListWithAll.length, (index) {
              final subject = subjectListWithAll[index];
              return Text(
                subject,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ).centered();
            });
          },
          onChanged: (newValue) {
            if (newValue != null) {
              controller.changesvlaue.value = true;
              controller.selectedSubject.value =
                  newValue == "All" ? "" : newValue;
              controller.seleectrdvalue1.value = newValue;
              controller.weeklytest();
              controller.livetest();
              controller.isVisible.value = true;
            }
          },
        );
      }),
    );
  }

  Widget _buildTabBarWithOnTap() {
    return Container(
      width: 600,
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.grey),
        borderRadius: BorderRadius.circular(25.0),
        // color: Vx.white,
      ),
      child: TabBar(
        automaticIndicatorColorAdjustment: true,
        controller: controller.tabController,
        indicatorPadding: const EdgeInsets.all(0),
        labelPadding: const EdgeInsets.symmetric(horizontal: 0),
        padding: const EdgeInsets.symmetric(horizontal: 0),
        indicatorWeight: 2.0,
        dividerHeight: 0,
        indicator: BoxDecoration(
          gradient: lineargrdient,
          borderRadius: BorderRadius.circular(20.0),
        ),
        labelColor: Colors.red,
        unselectedLabelColor: Colors.black,
        tabs: [
          _buildTab("ONGOING TESTS", 0).w(200),
          _buildTab("UPCOMING TESTS", 1).w(200),
        ],
      ),
    );
  }

  Widget _buildTab(String text, int index) {
    return Obx(() {
      final selected = controller.tabIndex.value == index;
      Color unselectedColor;
      if (index == 0) {
        unselectedColor = Colors.orange;
      } else {
        unselectedColor = const Color.fromARGB(255, 245, 11, 11);
      }
      // else {
      //   // unselectedColor = const Color.fromARGB(255, 245, 11, 11);
      // }

      return Tab(
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Text(
            text,
            style: TextStyle(
              color: selected
                  ? const Color.fromARGB(255, 240, 157, 185)
                  : unselectedColor,
            ),
          ),
        ),
      );
    });
  }

  buildButton(text, Color color) {
    return Container(
      alignment: Alignment.center,
      width: 200,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      height: 30,
      color: color,
      child: Text(text),
    ).paddingSymmetric(horizontal: 20);
  }

  buildAppbar() {
    return AppBar(
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Image.asset(
          //   Assets.images.headerLogo.path,
          //   height: 40,
          //   width: 110,
          //   fit: BoxFit.contain,
          // ),
          "Exam Prep Tool"
              .text
              .size(20)
              .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
              .color(Vx.white)
              .make(),
        ],
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(gradient: lineargrdient),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          Get.back();
        },
      ),
    );
  }
}
