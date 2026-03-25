import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:get/get.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';

class TestCard extends GetView<TestsearisController> {
  final dynamic data;
  final int index;
  final bool isAttempted;
  final VoidCallback onTap;

  const TestCard({
    super.key,
    required this.data,
    required this.index,
    required this.isAttempted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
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
          Center(
            child: Container(
              width: 300,
              height: 45, // <-- fixed height to prevent shifting
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              child: Text(
                capitalizeFirstLetters(data.testName ?? ""),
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
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildInfo(Icons.question_answer,
                    "${data.questions?.length ?? 0} ques"),
                _divider(),
                _buildInfo(null, "${data.totalMarks} marks"),
                _divider(),
                _buildInfo(null, "${data.timeData?.duration} mins"),
              ],
            ).w(700),
          ),
          _buildCard(
            controller
                .formatDateTime(data.timeData?.rawStartDate.toString() ?? ""),
            "Lang - English",
          ).w(700).p(0),
          InkWell(
            onTap: onTap,
            child: Container(
              alignment: Alignment.center,
              height: 45,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                isAttempted ? "View Analysis" : "Start",
                style: const TextStyle(color: Colors.black),
              ),
            ),
          ).paddingSymmetric(horizontal: 5),
        ],
      ),
    ).paddingSymmetric(horizontal: 8);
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
