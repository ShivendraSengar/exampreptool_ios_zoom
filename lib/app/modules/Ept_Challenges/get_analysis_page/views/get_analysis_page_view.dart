import 'package:exam_prep_tool/app/modules/Ept_Challenges/get_analysis_page/controllers/get_analysis_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class GetAnalysisPageView extends GetView<GetAnalysisPageController> {
  const GetAnalysisPageView({super.key});
  @override
  Widget build(BuildContext context) {
    // values list
    // final values = [65, 60, 105];

// // max value nikal lo
//     final maxValue = values.reduce((a, b) => a > b ? a : b);

// // ek factor le lo (jaise har 1 unit = 2 px height)
//     // final chartHeight = maxValue * 2.0 + 50; //
//     // final chartHeight = maxValue * 2.0 + 50; //
    return Scaffold(
      appBar: AppBar(
        title: const Text('GetAnalysisPageView'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          Obx(() => Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 45,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                  border: Border.all(width: 1, color: Vx.gray400),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    hint: const Text('Select Analysis Type'),
                    items: controller.selectedValues
                        .map((item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ))
                        .toList(),
                    value: controller.selectedItem.value.isEmpty
                        ? null
                        : controller.selectedItem.value,
                    onChanged: (val) {
                      controller.selectedItem.value = val ?? 'Course';
                      // Reset selections when switching type
                      controller.selectedCourse.value = null;
                      controller.selectedSubject.value = null;
                    },
                    buttonStyleData: ButtonStyleData(
                      height: 45,
                      width: 250,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                        border: Border.all(width: 1, color: Vx.gray400),
                      ),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(Icons.arrow_drop_down),
                      iconSize: 24,
                    ),
                    dropdownStyleData: const DropdownStyleData(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      offset: Offset(2, -7),
                    ),
                  ),
                ),
              ))),

          // Second Dropdown
          Obx(() {
            final selectedType = controller.selectedItem.value;

            final isCourse = selectedType == "Course";

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                  border: Border.all(width: 1, color: Vx.gray400),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2<dynamic>(
                    isExpanded: true,
                    hint: Text(
                      isCourse ? "Select Course" : "Select Subject Name",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    items: isCourse
                        ? controller.courseList.map((course) {
                            return DropdownMenuItem<Map<String, dynamic>>(
                              value: course,
                              child: Text(course["name"].toString()),
                            );
                          }).toList()
                        : controller.subjectList.map((subject) {
                            return DropdownMenuItem<String>(
                              value: subject,
                              child: Text(subject),
                            );
                          }).toList(),

                    // ✅ Bind correct value based on type
                    value: isCourse
                        ? controller.selectedCourse.value
                        : controller.selectedSubject.value,

                    // ✅ Handle selection
                    onChanged: (value) {
                      if (isCourse) {
                        controller
                            .onCourseSelected(value as Map<String, dynamic>);
                        print("🎯 Selected Course: ${value["name"]}");
                        controller.getAnalysisCourseDetails();
                      } else {
                        controller.onSubjectSelected(value as String);
                        print("🎯 Selected Subject: $value");
                        controller.getAnalysisSubjectDetails();
                      }
                    },

                    buttonStyleData: ButtonStyleData(
                      height: 45,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                        border: Border.all(width: 1, color: Vx.gray400),
                      ),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(Icons.arrow_drop_down),
                      iconSize: 24,
                    ),
                    dropdownStyleData: const DropdownStyleData(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      offset: Offset(2, -7),
                    ),
                  ),
                ),
              ),
            );
          }),

          // fetc dtata

          Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            final data = controller.analysisData.value;

            if (data == null) {
              return const Text("No data found");
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.heightBox,
                // Text(controller.prefutils.getID().toString()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    buildCardDetail(
                      Icons.fact_check,
                      "Total Students",
                      data.total?.toString() ?? "0",
                      onTap: () {
                        controller.getAnalysisSubjectDetails();
                      },
                    ),
                    buildCardDetail(
                      Icons.insert_chart_outlined,
                      "Your Rank",
                      data.userRank?.toString() ?? "0",
                      onTap: () {},
                    ),
                    buildCardDetail(
                      Icons.format_list_numbered,
                      "Total Questions",
                      data.totalQuestions?.toString() ?? "0",
                      onTap: () {},
                    ),
                  ],
                ).paddingSymmetric(horizontal: 8),
                8.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildCardDetail(
                      Icons.grading,
                      "Attempted",
                      data.attemptedQuestions?.toString() ?? "0",
                      onTap: () {},
                    ),
                    buildCardDetail(
                      Icons.check_circle_outline,
                      "Correct Answer",
                      data.correctAnswers?.toString() ?? "0",
                      onTap: () {},
                    ),
                    buildCardDetail(
                      Icons.cancel_outlined,
                      "Wrong Answer",
                      data.wrongAnswers?.toString() ?? "0",
                      onTap: () {},
                    ),
                  ],
                ).paddingSymmetric(horizontal: 8),
                16.heightBox,
              ],
            );
          }),
          Card(
              margin: const EdgeInsets.all(12),
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Obx(() {
                  final data = controller.analysisData.value;

                  if (data == null) {
                    return const Center(child: Text("No performance data"));
                  }

                  final subjects = ["Correct", "Wrong", "Attempted"];
                  final barValues = [
                    data.correctAnswers?.toDouble() ?? 0,
                    data.wrongAnswers?.toDouble() ?? 0,
                    data.attemptedQuestions?.toDouble() ?? 0,
                  ];

                  return Column(
                    children: [
                      const Text(
                        "Performance Summary",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AspectRatio(
                        aspectRatio: 1.2,
                        child: BarChart(
                          BarChartData(
                            // maxY: (barValues.reduce((a, b) => a > b ? a : b)) + 1,
                            gridData: const FlGridData(
                              show: false,
                              drawHorizontalLine: false,
                              horizontalInterval: 1,
                              // getDrawingHorizontalLine: (value) => FlLine(
                              //   color: Colors.grey.shade300,
                              //   strokeWidth: 1,
                              // ),
                            ),
                            borderData: FlBorderData(show: false),
                            titlesData: FlTitlesData(
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 30,
                                  interval: 1,
                                  getTitlesWidget: (value, meta) => Text(
                                    value.toInt().toString(),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    final index = value.toInt();
                                    if (index < subjects.length) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(
                                          subjects[index],
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      );
                                    }
                                    return const SizedBox.shrink();
                                  },
                                ),
                              ),
                              rightTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              topTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                            ),
                            barGroups: List.generate(barValues.length, (index) {
                              return BarChartGroupData(
                                x: index,
                                barRods: [
                                  BarChartRodData(
                                    toY: barValues[index],
                                    color: Colors.green.shade400,
                                    width: 35,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                              );
                            }),
                            groupsSpace: 25,
                            alignment: BarChartAlignment.spaceAround,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ))
        ]),
      ),
    );
  }

  Widget buildCardDetail(
    IconData icon,
    String text,
    String count, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: Colors.blue),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: Column(
          children: [
            Icon(icon),
            10.heightBox,
            Column(
              children: [
                Text(text),
                Text(count),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
