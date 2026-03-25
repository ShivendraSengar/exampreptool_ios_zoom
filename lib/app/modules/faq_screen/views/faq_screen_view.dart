import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';
import '../controllers/faq_screen_controller.dart';

class FaqScreenView extends GetView<FaqScreenController> {
  const FaqScreenView({Key? key}) : super(key: key);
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
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      children: [
                        30.heightBox,
                        buildText(
                            "Q. 1 ",
                            " How to register on ept ?",
                            "App to connect teachers and students across the world. Teachers can share knowledge and earn money in their free time, students can get clarification of their doubts by experts instantly.",
                            "Ans."),
                        30.heightBox,
                      ],
                    ),
                  ),
                ))));
  }

  Widget buildText(ques, headngtext, ans, heading1) {
    return Container(
      height: 900,
      child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          itemCount: 1,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              alignment: Alignment.center,
              // height: Get.height,
              width: double.infinity,
              decoration: BoxDecoration(
                color: HexColor("#13407A"),
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black, // Set the shadow color here
                    blurRadius: 5.0, // Adjust the blur radius
                    spreadRadius: 0.0, // Adjust the spread radius
                    offset: Offset(0, 2), // Adjust the offset
                  ),
                ],
              ),
              // shape: BoxShape.circle),
              child: Column(
                children: [
                  10.widthBox,
                  Row(
                    children: [
                      Text(
                        ques,
                        style: AppStyle.txtPoppinsSemiBold14White90002,
                      ),
                      10.widthBox,
                      Text(
                        headngtext,
                        style: AppStyle.txtPoppinsSemiBold14White90002,
                      )
                    ],
                  ),
                  10.heightBox,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        heading1,
                        style: AppStyle.txtPoppinsSemiBold14White90002,
                      ),
                      10.widthBox,
                      Container(
                        width: 220,
                        child: Text(
                          ans,
                          style: AppStyle.txtPoppinsMedium12White90002,
                          maxLines: 8,
                          textAlign: TextAlign.justify,
                        ).paddingOnly(bottom: 5, right: 8, left: 0),
                      ),
                    ],
                  ),
                  20.heightBox
                ],
              ).paddingSymmetric(horizontal: 15),
            ).paddingSymmetric(horizontal: 20, vertical: 10);
          }),
    );
  }

  buildAppbar() {
    return AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
          //Image.asset(
          //  Assets.images.headerLogo.path,
          //  height: 40,
          //  // color: Colors.white,
          //  width: 110,
          //  fit: BoxFit.contain,
          //),
          "Exam Prep Tool"
              .text
              .size(20)
              .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
              .color(Vx.white)
              .make(),
        ]),
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: lineargrdient),
        ));
  }
}
