import 'package:exam_prep_tool/app/data/modal/categories_filterdata.dart';
import 'package:exam_prep_tool/app/data/modal/course.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';
import '../controllers/more_courses_controller.dart';

class MoreCoursesView extends GetView<MoreCoursesController> {
  const MoreCoursesView({Key? key}) : super(key: key);

  // get isDiscountValid => null;

  @override
  Widget build(BuildContext context) {
    //controller.purchasedItemCount.value = controller.courdata
    //    .where((coursedetails) => coursedetails.purchased != "yes")
    //    .length;
    //log("item${controller.purchasedItemCount.value}");
    //int purchasedItemNOtCount = controller.courdata
    //    .where((coursedetails) => coursedetails.purchased != "no")
    //    .length;
    //log("notitem$purchasedItemNOtCount");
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
                            child: Column(
                              children: [
                                //Text("all lengh${controller.courdata.length}"),
                                //Text(
                                //    "not purchased${controller.purchasedItemCount.value}"),
                                //Text(" purchased${purchasedItemNOtCount}"),
                                Container(
                                  height: 900,
                                  child: Obx(() {
                                  final dataToShow =
                                        controller.filterlist.isNotEmpty
                                            ? controller.filterlist
                                            : controller.courdata;

                                    // Purchased == "yes" वाले हटाओ

                                    final filteredData = controller.filterlist
                                        .where((coursedetails) =>
                                            coursedetails.purchased != "yes")
                                        .toList();

                                    return GridView.builder(
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 2.0,
                                        mainAxisSpacing: 40.0,
                                        childAspectRatio: 3 / 5.9,
                                      ),
                                      itemCount: filteredData.length,
                                      padding:
                                          const EdgeInsets.only(bottom: 200),
                                      itemBuilder: (context, index) {
                                        var coursedetails = filteredData[index];
                                        // Check if a discount is applicable

                                        List<DiscountCodes>? discountCodes =
                                            coursedetails.discountCodes;
                                        var offercodes;

                                        if (discountCodes != null &&
                                            index >= 0 &&
                                            index < discountCodes.length) {
                                          offercodes = discountCodes[index];
                                        } else {
                                          // Handle the case where the index is out of bounds
                                          offercodes =
                                              null; // Or any other appropriate handling
                                        }
                                        int originalCost = int.parse(
                                            coursedetails.cost ?? '0');
                                        int discountPrice =
                                            coursedetails.discountPrice ?? 0;

                                        int discountedCost = discountPrice;

                                        String discountedCostString =
                                            discountedCost.toStringAsFixed(
                                                2); // Convert to string with 2 decimal places
                                        final bool isDiscountValid =
                                            controller.isDiscountValid(
                                                coursedetails.discountValidity);
                                        // final int price = isDiscountValid ? (discountedCost ?? 0) : (coursedetails.cost.toString() ?? 0);

                                        return Obx(() {
                                          if (controller.isLoading.isTrue) {
                                            return BuildShimmer(
                                              child: Column(
                                                children: [
                                                  buildSkeltion(),
                                                  buildSkeltion(),
                                                  buildSkeltion(),
                                                  buildSkeltion(),
                                                ],
                                              ),
                                            );
                                          } else {
                                            return Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                Container(
                                                  clipBehavior: Clip
                                                      .antiAliasWithSaveLayer,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    gradient: cardcolor,
                                                    boxShadow: const [
                                                      BoxShadow(
                                                        color: Colors.black,
                                                        blurRadius: 5.0,
                                                        spreadRadius: 0.0,
                                                        offset: Offset(0, 2),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Container(
                                                        height: 120,
                                                        width: double.infinity,
                                                        child: Image.network(
                                                          imageUrl +
                                                              coursedetails
                                                                  .image
                                                                  .toString(),
                                                          errorBuilder:
                                                              (BuildContext
                                                                      context,
                                                                  Object
                                                                      exception,
                                                                  StackTrace?
                                                                      stackTrace) {
                                                            return Image.asset(
                                                              'images/placeholder.jpeg', // Replace 'assets/placeholder_image.png' with your placeholder image path
                                                              fit: BoxFit.fill,
                                                            );
                                                          },
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                          height: 15.0),

                                                      Center(
                                                        child: Text(
                                                          coursedetails.title
                                                              .toString(), // Adjust 'maxLength' to your desired character limit
                                                          maxLines: 1,
                                                          style: const TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                          textAlign:
                                                              TextAlign.center,
                                                        ).centered(),
                                                      )
                                                          .paddingSymmetric(
                                                              horizontal: 10)
                                                          .w(120)
                                                          .centered(),
                                                      10.heightBox,
                                                      buildCard(
                                                        "course Id"
                                                            .toUpperCase(),
                                                        coursedetails.number
                                                            .toString()
                                                            .toUpperCase(),
                                                      ),
                                                      buildCard(
                                                        "duration"
                                                            .toUpperCase(),
                                                        "${coursedetails.durationInMonths.toString()} days",
                                                      ),
                                                      //buildCard("off".toUpperCase(),
                                                      //    "${discountCodes?.first.discountPercent ?? ""}"),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            "Amount",
                                                            style: TextStyle(
                                                                color:
                                                                    Vx.white),
                                                          ),
                                                          if (coursedetails
                                                                  .discount ==
                                                              "yes")
                                                            Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .end,
                                                              children: [
                                                                //Text(isDiscountValid
                                                                //    ? 'Discounted Price: $discountedCost'
                                                                //    : 'Actual Cost: ${coursedetails.cost.toString()}'),
                                                                Text(
                                                                  "Rs. ${coursedetails.cost.toString()}",
                                                                  style: const TextStyle(
                                                                      color: Vx
                                                                          .white,
                                                                      decoration:
                                                                          TextDecoration
                                                                              .lineThrough,
                                                                      decorationColor:
                                                                          Colors
                                                                              .white),
                                                                ),
                                                                Text(
                                                                  isDiscountValid
                                                                      ? 'Rs. $discountedCost'
                                                                      : 'Rs. ${coursedetails.cost.toString()}',
                                                                  style: const TextStyle(
                                                                      color: Vx
                                                                          .green500),
                                                                ),
                                                              ],
                                                            )
                                                          else
                                                            Text(
                                                              "Rs. ${coursedetails.cost.toString()}",
                                                              style:
                                                                  const TextStyle(
                                                                      color: Vx
                                                                          .white),
                                                            ),
                                                        ],
                                                      ).p(8),
                                                      1.heightBox,
                                                      if (coursedetails
                                                              .discount ==
                                                          "yes")
                                                        Row(
                                                          children: [
                                                            8.widthBox,
                                                            const Icon(
                                                              Icons.alarm,
                                                              size: 20,
                                                              color:
                                                                  Colors.yellow,
                                                            ),
                                                            Text(
                                                              " ${coursedetails.discountValidity != null ? controller.getDaysUntilDate(coursedetails.discountValidity) : 'N/A'} days left"
                                                                  .toUpperCase(),
                                                              style: const TextStyle(
                                                                  color: Colors
                                                                      .yellow,
                                                                  fontSize: 14),
                                                            ),
                                                          ],
                                                        ),
                                                      // 14.heightBox,
                                                      14.heightBox,
                                                    ],
                                                  ),
                                                ).paddingSymmetric(
                                                    horizontal: 8),
                                                Positioned(
                                                  left: 50,
                                                  right: 50,
                                                  bottom: -15,
                                                  child: InkWell(
                                                    onTap: () {
                                                      print(
                                                          "object${coursedetails.rating}");
                                                      print(
                                                          "purchase${coursedetails.purchased}");

                                                      Get.toNamed(
                                                          Routes
                                                              .COURSE_SUBSCRIBE,
                                                          arguments: [
                                                            coursedetails.image,
                                                            coursedetails.title,
                                                            coursedetails
                                                                .number,
                                                            coursedetails
                                                                        .discount ==
                                                                    "yes"
                                                                ? '$discountedCost'
                                                                : '${coursedetails.cost.toString()}',
                                                            coursedetails
                                                                .durationInMonths,
                                                            coursedetails
                                                                .description,
                                                            coursedetails.id,
                                                            coursedetails
                                                                .courseType,
                                                            offercodes?.code ??
                                                                "",
                                                            offercodes
                                                                    ?.discountPercent ??
                                                                "",
                                                            offercodes
                                                                    ?.endDate ??
                                                                "",
                                                            coursedetails
                                                                    .exam?.id ??
                                                                "",
                                                            print(
                                                                "abababaab${coursedetails.exam!.id.toString()}")
                                                          ]);
                                                    },
                                                    child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      height: 40,
                                                      decoration: BoxDecoration(
                                                        boxShadow: const [
                                                          BoxShadow(
                                                            color: Colors.black,
                                                            blurRadius: 5.0,
                                                            spreadRadius: 0.0,
                                                            offset:
                                                                Offset(0, 2),
                                                          ),
                                                        ],
                                                        borderRadius:
                                                            const BorderRadius
                                                                .all(
                                                          Radius.circular(30),
                                                        ),
                                                        gradient: buttonColor,
                                                      ),
                                                      child: const Text(
                                                        'View more',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                        ),
                                                        textAlign:
                                                            TextAlign.center,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            );
                                          }
                                        });
                                      },
                                    );
                                  }),
                                )
                              ],
                            ).p(3),
                          ),
                        );
                }))));
  }

  Widget buildCard(text, textid) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          alignment: Alignment.center,
          // decoration: BoxDecoration(color: Vx.white),
          child: Text(
            text,
            style: AppStyle.txtPoppinsMedium12White90002,
          ),
        ),
        //25.widthBox,
        Container(
          width: 70,
          alignment: Alignment.centerRight,
          // decoration: BoxDecoration(color: Vx.white),
          child: Text(
            textid,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              color: Colors.white,
            ),

            //textAlign: TextAlign.justify,
          ),
        ),
      ],
    ).p(8);
  }

  buildAppbar() {
    return AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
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
