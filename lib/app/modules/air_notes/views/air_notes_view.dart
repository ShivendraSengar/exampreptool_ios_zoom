import 'package:exam_prep_tool/app/data/modal/subjectfilterlist/subjectfilter.dart';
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
import '../controllers/air_notes_controller.dart';

class AirNotesView extends GetView<AirNotesController> {
  const AirNotesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(gradient: lineargrdient),
        child: SafeArea(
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
                            child: Column(children: [
                              60.heightBox,
                              //Text(controller.data.length.toString()),
                              "Air notes -1"
                                  .toUpperCase()
                                  .text
                                  .textStyle(
                                      AppStyle.txtPoppinsSemiBold14White90002)
                                  .make(),

                              40.heightBox,
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 25, right: 25),
                                child: Container(
                                    height: 52,
                                    width: 320,
                                    decoration: BoxDecoration(
                                        color: HexColor("#F3FFFF"),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(25)),
                                        border: Border.all(
                                            width: 1, color: Colors.grey)),
                                    padding: const EdgeInsets.only(
                                        left: 8, right: 0),
                                    // alignment: Alignment.center,
                                    child: Obx(() {
                                      // Loading indicator while data is being fetched
                                      if (controller.isLoading.value) {
                                        return const CircularProgressIndicator();
                                      }

                                      // DropdownButton to display the data
                                      return DropdownButton<String>(
                                          alignment: Alignment.center,
                                          hint: const Text("Choose Subject"),
                                          dropdownColor: Colors.grey.shade300,
                                          isExpanded: true,
                                          underline:
                                              Container(color: Colors.black),
                                          icon: Container(
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            alignment: Alignment.center,
                                            height: 95,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient: buttonColor,
                                            ),
                                            child: const Icon(
                                              Icons.arrow_drop_down,
                                              color: Colors.white,
                                              size: 38,
                                            ),
                                          ),
                                          items: List.generate(
                                              controller.courdata1.length,
                                              (index) {
                                            final subject =
                                                controller.courdata1[index];
                                            final isLast = index ==
                                                controller.courdata1.length - 1;

                                            return DropdownMenuItem<String>(
                                              alignment: Alignment.centerLeft,
                                              value: subject.subject,
                                              //  Wrap से overflow issue solve
                                              child: Wrap(
                                                children: [
                                                  Text(
                                                    subject.subject ?? "",
                                                    maxLines: null,
                                                    softWrap: true,
                                                  ),
                                                  if (!isLast)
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
                                            return controller.courdata1
                                                .map((subject) {
                                              return Text(
                                                subject.subject ?? "",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ).centered();
                                            }).toList();
                                          },
                                          value: controller.selectedValue.value,
                                          // onChanged: (value) {
                                          //   controller.selectedValue.value =
                                          //       value!;
                                          // },
                                          onChanged: (String? newVal) {
                                            // Find the full selected subject object by name
                                            SelectedSubjectlist?
                                                selectedSubject = controller
                                                    .courdata1
                                                    .firstWhereOrNull(
                                                        (subject) =>
                                                            subject.subject ==
                                                            newVal);

                                            if (selectedSubject != null) {
                                              // Store the selected subject name and the full object
                                              controller.selectedValue.value =
                                                  selectedSubject.subject;
                                              controller.selectedSubject1
                                                  .value = selectedSubject;

                                              // Print the selected subject details
                                              print(
                                                  'Selected Subject Name: ${controller.selectedValue.value}');
                                              // print('Selected Subject Details: ${controller.selectedSubject.value.id}');

                                              // Call a method or perform any action with the selected subject
                                              controller.isVisible.value = true;
                                              controller.showpdfview();
                                            }
                                          });
                                    })),
                              ),

                              20.heightBox,
                              Obx(() {
                                final isVisible = controller.isVisible.value;
                                final showPdf = controller.showpdf.value;

                                return SizedBox(
                                  width: 650,
                                  height: isVisible ? 600 : 200,
                                  child: Container(
                                    child: isVisible && showPdf.isEmpty
                                        ? Center(
                                            child: CustomAlertBox(
                                                title: "No data found",
                                                message: "",
                                                onOkPressed: () {
                                                  controller.isVisible.value =
                                                      false;
                                                }),
                                          )
                                        : isVisible
                                            ? ListView.builder(
                                                itemCount: showPdf.length,
                                                itemBuilder: (context, index) {
                                                  var data = showPdf[index];

                                                  return Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(vertical: 2),
                                                    child: Card(
                                                      color: Colors
                                                          .white, // optional background color for visibility
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: SizedBox(
                                                        height: 45,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Expanded(
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            12),
                                                                child: Text(
                                                                  data.title ??
                                                                      "", // no need toString() with null check
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize:
                                                                        16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              height: 25,
                                                              width: 65,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .blue
                                                                    .shade900, // visible background for button
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8),
                                                              ),
                                                              child: const Text(
                                                                "View",
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 12),
                                                          ],
                                                        ).onTap(() {
                                                          final url =
                                                              data.file?.url;
                                                          if (url != null &&
                                                              url.isNotEmpty) {
                                                            Get.toNamed(
                                                              Routes
                                                                  .SHOW_PDF_VIEW,
                                                              arguments: url,
                                                            );
                                                          } else {
                                                            Get.snackbar(
                                                              "Error",
                                                              "No PDF URL found",
                                                              snackPosition:
                                                                  SnackPosition
                                                                      .BOTTOM,
                                                            );
                                                          }
                                                        }),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ).paddingSymmetric(
                                                horizontal: 10,
                                              )
                                            : Container(), // Empty container when isVisible is false
                                  ).paddingSymmetric(
                                    horizontal: 10,
                                  ),
                                );
                              }),
                            ]),
                          ));
                }))));
  }

  buildAppbar() {
    return AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
          // Image.asset(
          //   Assets.images.headerLogo.path,
          //   height: 40,
          //   // color: Colors.white,
          //   width: 110,
          //   fit: BoxFit.contain,
          // ),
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
