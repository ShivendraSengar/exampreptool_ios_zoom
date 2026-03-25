import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/today_test_controller.dart';

class TodayTestView extends GetView<TodayTestController> {
  const TodayTestView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('TodayTestView'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(children: [
            //  Search Field
            Container(
              padding: EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(width: 1, color: Colors.blue)),
              child: TextField(
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search test by name",
                ),
                onChanged: (value) {
                  controller.searchText.value = value; //
                },
              ),
            ).p(8),

            10.heightBox,
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredTests.isEmpty) {
                return const Center(
                    child: Text(
                  "There is no any daily test for now !! \nPlease visit again.",
                  textAlign: TextAlign.center,
                ));
              }

              return Container(
                height: 900,
                // color: Colors.red,
                // margin: const EdgeInsets.only(bottom: 10),
                child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.filteredTests.length,
                    itemBuilder: (context, index) {
                      final data = controller.filteredTests[index];
                      final isAttempted =
                          data.attempted?.toLowerCase() == "yes";

                      // check for section header
                      bool showHeader = false;
                      if (index == 0) {
                        showHeader = true;
                      } else {
                        final prev = controller.filteredTests[index - 1];
                        if ((prev.attempted?.toLowerCase() == "yes") !=
                            isAttempted) {
                          showHeader = true;
                        }
                      }
                      return Container(
                        width: 350,
                        // height: 200,
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white,
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black,
                              blurRadius: 5,
                              spreadRadius: 0,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            4.heightBox,
                            Text(
                              isAttempted ? "✅ Attempted" : "⏳ Not Attempted",
                              style: TextStyle(
                                color:
                                    isAttempted ? Colors.green : Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Center(
                              child: Container(
                                width: 300,
                                height:
                                    45, // <-- fixed height to prevent shifting
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                alignment: Alignment.center,
                                child: Text(
                                  capitalizeFirstLetters(
                                      data.testName.toString()),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.black),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            4.heightBox,
                            Container(
                              height: 40,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 0),
                              child: Row(
                                // mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildInfo(Icons.question_answer,
                                      "${data.questions!.length.toString()} questions"),
                                  _divider(),
                                  _buildInfo(null,
                                      "${data.totalMarks.toString()}  marks"),
                                  _divider(),
                                  _buildInfo(null,
                                      "${data.timeData!.duration.toString()} mins"),
                                ],
                              ).w(700).paddingSymmetric(horizontal: 12),
                            ),
                            _buildCard(
                              controller.formatDateTime(
                                  data.timeData?.rawStartDate.toString() ?? ""),
                              "Lang - English",
                            ).w(700).p(0),
                            isAttempted
                                ? InkWell(
                                    onTap: () {},
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 45,
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: const Text(
                                        "Start",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ).paddingSymmetric(horizontal: 5, vertical: 5)
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: () {},
                                          child: Container(
                                            alignment: Alignment.center,
                                            height: 45,
                                            decoration: BoxDecoration(
                                              color: Colors.green,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: const Text(
                                              "Practice test",
                                              style: TextStyle(
                                                  color: Colors.black),
                                            ),
                                          ),
                                        ).paddingSymmetric(
                                            horizontal: 5, vertical: 5),
                                      ),
                                      Expanded(
                                        child: InkWell(
                                          onTap: () {},
                                          child: Container(
                                            alignment: Alignment.center,
                                            height: 45,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade400,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: const Text(
                                              "View",
                                              style: TextStyle(
                                                  color: Colors.black),
                                            ),
                                          ),
                                        ).paddingSymmetric(
                                            horizontal: 5, vertical: 5),
                                      )
                                    ],
                                  ),
                          ],
                        ),
                      ).paddingSymmetric(horizontal: 8);
                    }),
              );
            })
          ]),
        ));
  }

  Widget _buildInfo(IconData? icon, String text) {
    return Row(
      children: [
        if (icon != null) Icon(icon, color: Vx.gray200, size: 18),
        3.widthBox,
        Text(text, style: const TextStyle(color: Colors.black)),
      ],
    );
  }

  Widget _divider() => const Padding(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8.0),
        child: VerticalDivider(thickness: 1, color: Colors.grey),
      );

  Widget _buildCard(String time, String lang) {
    return Row(
      children: [
        Icon(Icons.watch_later, color: Colors.grey.shade200),
        5.widthBox,
        Text(time, style: AppStyle.txtPoppinsSemiBold14Black),
        _divider(),
        Text(lang, style: const TextStyle(color: Colors.black)),
      ],
    ).paddingSymmetric(horizontal: 10, vertical: 8);
  }

  String capitalizeFirstLetters(String text) {
    return text
        .toLowerCase()
        .split(' ')
        .map((word) =>
            word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : '')
        .join(' ');
  }
}
