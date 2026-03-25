import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/daily_test_page_controller.dart';

class DailyTestPageView extends GetView<DailyTestPageController> {
  const DailyTestPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(gradient: lineargrdient),
        child: SafeArea(
            child: Scaffold(
                appBar: buildAppbar(),
                body: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(gradient: lineargrdient),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        Assets.images.dailyTest.path,
                        height: 180,
                        fit: BoxFit.fill,
                        width: double.infinity,
                      ),
                      20.heightBox,
                      Obx(() => Column(
                            children: [
                              buildButton("Get Analysis",
                                  isSelected: controller.selectedButton.value ==
                                      "Get Analysis", onTap: () {
                                Get.toNamed(Routes.GET_ANALYSIS_PAGE);
                              }
                                  // controller.selectButton("Get Analysis"),
                                  ),
                              buildButton("Previous Test",
                                  isSelected: controller.selectedButton.value ==
                                      "Previous Test", onTap: () {
                                // controller.selectButton("Previous Test"),
                                Get.toNamed(Routes.PREVIOUS_TEST_PAGE);
                              }),
                              buildButton("Today Test",
                                  isSelected: controller.selectedButton.value ==
                                      "Today Test", onTap: () {
                                // controller.selectButton("Today Test"),
                                Get.toNamed(Routes.TODAY_TEST);
                              }),
                            ],
                          )),
                      const SizedBox(height: 20),

                      // Content Section
                      // Expanded(
                      //   child: Obx(() {
                      //     switch (controller.selectedButton.value) {
                      //       case "Get Analysis":
                      //         return getAnalysisTest();
                      //       case "Previous Test":
                      //         return getPreviousTest();
                      //       case "Today Test":
                      //         return getTodayTest();
                      //       default:
                      //         return const SizedBox();
                      //     }
                      //   }),
                      // ),
                    ],
                  ),
                ))));
  }

  // Button widget
  Widget buildButton(
    String text, {
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 45,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : const Color(0xFF71706F),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: Colors.grey),
        ),
        child: Text(
          text,
          style: const TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // Widget for Get Analysis
  Widget getAnalysisTest() {
    return const Center(
      child: Text(
        "Analysis Data",
        style: TextStyle(fontSize: 20, color: Colors.red),
      ),
    );
  }

  // Widget for Previous Test
  Widget getPreviousTest() {
    return const Center(
      child: Text(
        "Previous Test Data",
        style: TextStyle(fontSize: 20),
      ),
    );
  }

  // Widget for Today Test
  Widget getTodayTest() {
    return const Center(
      child: Text(
        "Today Test Data",
        style: TextStyle(fontSize: 20),
      ),
    );
  }

  // Widget buildButton(
  //   String text, {
  //   required bool isSelected,
  //   required VoidCallback onTap,
  // }) {
  //   return GestureDetector(
  //     onTap: onTap,
  //     child: Container(
  //       alignment: Alignment.center,
  //       height: 45,
  //       width: double.infinity,
  //       margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
  //       decoration: BoxDecoration(
  //         color: isSelected
  //             ? Colors.blue
  //             : const Color.fromARGB(255, 113, 111, 111),
  //         borderRadius: BorderRadius.circular(8),
  //         border: Border.all(width: 1, color: Colors.grey),
  //       ),
  //       child: Text(
  //         text,
  //         style: const TextStyle(
  //             color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
  //       ),
  //     ),
  //   );
  // }

  buildAppbar() {
    return AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
          "Examprep Tool"
              .text
              .size(20)
              .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
              .color(Vx.white)
              .make(),
        ]),
        flexibleSpace: Container(
          decoration: BoxDecoration(color: HexColor("#1b4a86")),
        ));
  }
}
