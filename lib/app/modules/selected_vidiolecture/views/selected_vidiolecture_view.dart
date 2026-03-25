import 'package:exam_prep_tool/app/data/modal/buycourses_modal.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_alert_dialog.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';
import '../controllers/selected_vidiolecture_controller.dart';

class SelectedVidiolectureView extends GetView<SelectedVidiolectureController> {
  const SelectedVidiolectureView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: buildAppbar(),
      body: Obx(() {
        return controller.isLoading.isTrue
            ? BuildShimmer(
                child: Column(
                  children: [
                    buildSkeltion(),
                    buildSkeltion(),
                    buildSkeltion(),
                    buildSkeltion(),
                  ],
                ),
              )
            : Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(gradient: lineargrdient),
                child: SingleChildScrollView(
                  //physics: NeverScrollableScrollPhysics(),
                  child: Column(children: [
                    30.heightBox,

                    //Text(controller.vidiolist.first.exam!.subjects.toString()),
                    //Text(controller.subject.toString()),
                    //Text(controller.courdata.length.toString()),

                    "video lectures"
                        .toUpperCase()
                        .text
                        .textStyle(AppStyle.txtPoppinsSemiBold14White90002)
                        .make(),
                    20.heightBox,
                    //first dropdown
                    // First Dropdown (Choose Course)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: HexColor("#F3FFFF"),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(25)),
                          border: Border.all(width: 1, color: Colors.grey),
                        ),
                        padding: const EdgeInsets.only(left: 8, right: 0),
                        child: Obx(() {
                          // ✅ Only active courses
                          final filteredData = controller.userdetais
                              .where((coursedetails) =>
                                  coursedetails.active == "yes")
                              .toList();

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
                            value: controller.seleectrdvalue33.value,
                            items: List.generate(filteredData.length, (index) {
                              final course = filteredData[index];
                              return DropdownMenuItem<CourseSub>(
                                value: course,
                                child: Wrap(
                                  children: [
                                    Text(
                                      course.name.toString(),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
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
                              return List.generate(filteredData.length,
                                  (index) {
                                final course = filteredData[index];
                                return Text(
                                  course.name.toString(),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ).centered();
                              });
                            },
                            onChanged: (CourseSub? newVal) {
                              controller.subjectList.clear();
                              controller.seleectrdvalue3.value =
                                  null; // reset subject dropdown

                              if (newVal != null) {
                                controller.subjectList.addAll(
                                    newVal.courseId!.exam!.subjects!.toList());
                                controller.selectedid.value =
                                    newVal.courseId!.exam!.id.toString();
                                controller.seleectrdvalue33.value = newVal;

                                print(
                                    "✅ Selected Course ID: ${controller.selectedid.value}");
                              }
                            },
                          );
                        }),
                      ),
                    ),
                    20.heightBox,

                    // Second dropdown
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: HexColor("#F3FFFF"),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(28)),
                          border: Border.all(width: 1, color: Colors.grey),
                        ),
                        padding: const EdgeInsets.only(left: 20, right: 0),
                        child: Obx(() {
                          final subjects = controller.subjectList;

                          return DropdownButton<String>(
                            hint: const Text("Select Subject"),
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
                            value: controller.seleectrdvalue3.value,
                            items: List.generate(subjects.length, (index) {
                              final subject = subjects[index];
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
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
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
                              return List.generate(subjects.length, (index) {
                                final subject = subjects[index];
                                return Text(
                                  subject,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ).centered();
                              });
                            },
                            onChanged: (newVal) {
                              if (newVal != null) {
                                controller.selectedSubject.value = newVal;
                                controller.seleectrdvalue3.value = newVal;

                                print(
                                    "✅ Selected Subject: ${controller.seleectrdvalue3.value}");

                                // Call API or any action
                                controller.getVideos();
                                controller.isVisible.value = true;
                              }
                            },
                          );
                        }),
                      ),
                    ),
                    20.heightBox,
                    // Text(controller.vidiolistcorret.length.toString()),

                    Obx(() {
                      final isVisible = controller.isVisible.value;
                      final showPdf = controller.vidiolistcorret.value;

                      // Determine the height of the SizedBox based on isVisible and showPdf
                      double sizedBoxHeight = isVisible ? Get.height : 200;

                      return SizedBox(
                        height: sizedBoxHeight,
                        child: Container(
                          child: isVisible && showPdf.isEmpty
                              ? Center(
                                  child: CustomAlertBox(
                                    title: "No data found",
                                    message: "",
                                    onOkPressed: () {
                                      controller.isVisible.value = false;
                                    },
                                  ),
                                ).marginOnly(bottom: 380)
                              : isVisible
                                  ? buildvidios1()
                                  : Container(),
                        ),
                      );
                    }),
                  ]),
                ));
      }),
    ));
  }

  buildvidios1() {
    return Container(
            //height: 550,
            child: ListView.builder(
      padding: const EdgeInsets.only(bottom: 300),
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      itemCount: controller.vidiolistcorret.length,
      itemBuilder: (context, index) {
        var playlist = controller.vidiolistcorret[index];

        return
            // controller.isLoading.isTrue
            //    ? BuildShimmer(
            //        child: Column(
            //          children: [
            //            buildSkeltion(),
            //            buildSkeltion(),
            //            buildSkeltion(),
            //            buildSkeltion(),
            //          ],
            //        ),
            //      )
            //    :
            Container(
          height: 90,
          // padding: const EdgeInsets.symmetric(vertical: 20),
          alignment: Alignment.center,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black,
                blurRadius: 5.0,
                spreadRadius: 0.0,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //SizedBox(width: 20), // Use SizedBox instead of 20.heightBox
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Text(
                  //  playlist.uploadId!.first.file!.url
                  //      .toString(),
                  //  style:
                  //      AppStyle.txtPoppinsSemiBold14White90002,
                  //  textAlign: TextAlign.justify,
                  //),
                  Text(
                    playlist.title.toString(),
                    style: AppStyle.txtPoppinsSemiBold16Black,
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(
                    width: 200,
                    child: Text(
                      playlist.description.toString(),
                      style: AppStyle.txtPoppinsSemiBold14Black,
                      //textAlign: TextAlign.justify,
                      overflow: TextOverflow.ellipsis, // Handle overflow
                      maxLines: 4, // Limit the number of lines
                    ),
                  ),
                ],
              ).expand(),
              const SizedBox(width: 10),
              // Stack(alignment: Alignment.center, children: [
              //   Container(
              //     height: 110,
              //     width: 150,
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(25),
              //     ),
              //     child: Opacity(
              //       opacity: 0.4,

              //       // Set the desired opacity value
              //       child: Image.asset(
              //         Assets.images.vidio.path,
              //         fit: BoxFit.fill,
              //       ),
              //     ),
              //   ),
              //   Positioned(
              //       child: Container(
              //           height: 35,
              //           width: 60,
              //           decoration: BoxDecoration(
              //               color: Colors.red,
              //               borderRadius: BorderRadius.circular(10)),
              //           child: const Icon(
              //             Icons.play_arrow,
              //             color: Colors.white,
              //           )))
              // ]).onTap(() {

              //   final url = playlist.uploadId!.first.file!.url;
              //   Get.toNamed(Routes.PLAY_VIDIO, arguments: url);
              // }),

              Container(
                alignment: Alignment.center,
                height: 40,
                width: 90,
                decoration: BoxDecoration(
                    color: Colors.blue.shade900,
                    borderRadius: BorderRadius.circular(10)),
                child: const Text(
                  "Watch",
                  style: TextStyle(color: Colors.white),
                ),
              ).onTap(() {
                final url = playlist.uploadId!.first.file!.url;
                Get.toNamed(Routes.PLAY_VIDIO, arguments: url);
              }),
              30.heightBox
            ],
          ).paddingSymmetric(horizontal: 10, vertical: 0),
        ).paddingSymmetric(horizontal: 25, vertical: 8).onTap(() {
          final url = playlist.uploadId!.first.file!.url;

          //    controller.vidiolist.first.uploadId?.first.file?.url;
          ////if (url != null) {
          Get.toNamed(Routes.PLAY_VIDIO, arguments: url);
        });
      },
    ).marginOnly(bottom: 0))
        .marginOnly(bottom: 0);
  }

  buildAppbar() {
    return AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        // title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
        //   Image.asset(
        //     Assets.images.headerLogo.path,
        //     height: 40,
        //     // color: Colors.white,
        //     width: 110,
        //     fit: BoxFit.contain,
        //   ),
        //   "Exam Prep Tool"
        //       .text
        //       .size(20)
        //       .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
        //       .color(Vx.white)
        //       .make(),
        // ]),
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: lineargrdient),
        ));
  }
}
