import 'package:exam_prep_tool/app/modules/cupan_discount/controllers/cupan_discount_controller.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class CupanHeaderView extends GetView<CupanDiscountController> {
  const CupanHeaderView({super.key});

  @override
  Widget build(BuildContext context) {
    String coursePriceString = controller.arguments[3] ?? '0';

// Assuming controller.arguments[9] contains the coupon discount as a String
    String couponDiscountString = controller.arguments[9] ?? '0';

// Convert the strings to integers
// Convert the strings to integers
    int coursePrice = int.tryParse(coursePriceString ?? "0") ?? 0;
    int couponDiscount = int.tryParse(couponDiscountString ?? '0') ?? 0;

// Calculate the discount percentage
// Calculate the discount amount
    double discountPercentage = (couponDiscount / 100) * coursePrice;
    RxInt finalCost = 0.obs;
    finalCost.value = (coursePrice - discountPercentage).toInt();
    RxInt finalReferalCost = 0.obs;
    finalReferalCost.value = (controller.ReferaldiscountPercentage).toInt();
    return Column(
      children: [
        Text(
          "Order Details",
          style: AppStyle.txtPoppinsSemiBold18Black,
        ),
        8.heightBox,
        const Divider(
          height: 2,
          color: Colors.grey,
        ),
        10.heightBox,
        Container(
          height: 120,
          // width: 280,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  height: 90,
                  width: 90,
                  child: Image.network(
                    imageUrl + controller.arguments[0].toString(),
                    errorBuilder: (BuildContext context, Object exception,
                        StackTrace? stackTrace) {
                      return Image.asset(
                        'images/placeholder.jpeg', // Replace 'assets/placeholder_image.png' with your placeholder image path
                        fit: BoxFit.fill,
                      );
                    },
                    fit: BoxFit.fill,
                  )),
              10.widthBox,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  5.heightBox,
                  Center(
                      child: Text(
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    controller.arguments[1].toString() ?? "",
                    style: AppStyle.txtPoppinsMedium16darkGray,
                  )).centered().w(200),
                  8.heightBox,
                  buildRow("Duration",
                      "${controller.arguments[4].toString()} days" ?? ""),
                  5.heightBox,

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Course ID",
                        style: AppStyle.txtPoppinsSemiBold16Black,
                      ),
                      20.widthBox,
                      Text(
                        controller.arguments[2].toString() ?? "",
                        style: TextStyle(overflow: TextOverflow.ellipsis),
                      ).w(110)
                    ],
                  ),

                  // buildRow("Course ID",
                  //         controller.arguments[2].toString() ?? "")
                  //     .w(120),
                ],
              )
            ],
          ),
        ),
        40.heightBox,
        Obx(() => Visibility(
            visible: controller.showCouponSection.value,
            child: controller.arguments[8] != null &&
                    controller.arguments[8].isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Enter coupon code'.toUpperCase(),
                              border: InputBorder.none,
                            ),
                            // Capture user input and update the coupon code in the controller
                            onChanged: (value) {
                              controller.couponCode.value = value;
                            },
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            controller.toggleCouponSection();
                            // Check if the entered coupon code is correct
                            if (controller.couponCode.value ==
                                controller.arguments[8]) {
                              // Apply coupon logic
                              controller.finalCostdata.value = finalCost.value;
                              print(
                                  "controller.finalCostdata.value  ${controller.finalCostdata.value}");
                              controller.toggleCoupon();
                            } else {
                              // Show a message indicating that the coupon code is not correct
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Coupon code is not correct'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                          child: Obx(
                            () => Text(
                              controller.isCouponApplied.value
                                  ? 'Applied'
                                  : 'Apply',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                    .p(0)
                    .box
                    .roundedSM
                    .color(Colors.white)
                    .border(color: Colors.black, width: 2.0)
                    .make()
                : const SizedBox())),

        20.heightBox,
        Obx(() => Visibility(
              visible: controller.showCouponSection.value,
              child: controller.arguments[8] != null &&
                      controller.arguments[8].isNotEmpty
                  ? Container(
                      height: 140,
                      width: 700,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image:
                                  AssetImage(Assets.images.coupanImage.path))),
                      child: Row(
                        children: [
                          RotatedBox(
                            quarterTurns:
                                3, // 90 degrees counter-clockwise rotation
                            child: Text(
                              'Coupon'.toUpperCase(),
                              style: AppStyle.txtPoppinsSemiBold18White90002,
                            ), // Optional: Define the text style
                          ),
                          10.widthBox,
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${controller.arguments[8]}"
                                                .toUpperCase() ??
                                            "",
                                        style: AppStyle
                                            .txtPoppinsSemiBold14White90002,
                                      ),
                                      Text(
                                        "flat ${controller.arguments[9]} % off"
                                                .toUpperCase() ??
                                            "",
                                        style: AppStyle
                                            .txtPoppinsSemiBold14White90002,
                                      ),
                                    ],
                                  ),
                                  180.widthBox,
                                  Obx(() {
                                    return controller.isCouponApplied.value !=
                                            true
                                        ? Container(
                                            alignment: Alignment.center,
                                            height: 30,
                                            width: 90,
                                            color: Colors.white,
                                            child: Text(
                                              'Apply',
                                              style: AppStyle
                                                  .txtPoppinsMedium14Gray90002,
                                            ),
                                          ).onTap(() {
                                            controller.finalCostdata.value =
                                                finalCost.value;
                                            print(
                                                "controller.finalCostdata.value  ${controller.finalCostdata.value}");
                                            controller.toggleCoupon();
                                            print("object");
                                          })
                                        : Container(
                                            alignment: Alignment.center,
                                            height: 30,
                                            width: 90,
                                            color: Colors.white,
                                            child: Text(
                                              'Applied',
                                              style: AppStyle
                                                  .txtPoppinsMedium14Gray90002,
                                            ),
                                          ).onTap(() {
                                            controller.finalCostdata.value =
                                                finalCost.value;
                                            print(
                                                "controller.finalCostdata.value  ${controller.finalCostdata.value}");
                                            controller.toggleCoupon();
                                            controller.toggleCouponSection();
                                            print("object");
                                          });
                                  })
                                ],
                              ),
                              Text(
                                "Valid until ${controller.arguments[10] != null ? controller.formatDate(controller.arguments[10].toString()) : 'N/A'}"
                                    .toUpperCase(),
                                style: AppStyle.txtPoppinsSemiBold16White90002,
                              ),
                            ],
                          ),
                        ],
                      ).p(10),
                    )
                  : const SizedBox(),
            )),
        40.heightBox,

        ///// Referral code
        Obx(() => Visibility(
              visible: controller.showReferralSection.value,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 45,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 1.3, color: Vx.green700)),
                        child: TextField(
                          textAlign: TextAlign.center,
                          controller: controller.correctReferralCode,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter referral code",
                          ),
                          onChanged: (value) {
                            controller.referalCode.value = value;
                          },
                        ).p(0),
                      ).expand(),
                      10.widthBox,
                      Container(
                        alignment: Alignment.center,
                        height: 35,
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: horizontalGradient,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            if (controller.correctReferralCode.text.isEmpty) {
                              showToastMessage(
                                  'Please Enter Referral Code', "");
                            } else {
                              if (controller.finalCost.value <= 10) {
                                showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: const Text("Alert"),
                                        content: const Text(
                                            "No Referral discount allowed for this course"),
                                        actions: <Widget>[
                                          const Text("OK").onTap(() {
                                            Navigator.pop(context);
                                          }),
                                        ],
                                      );
                                    });
                              } else {
                                controller.toggleCouponSection();
                                controller.togglereferral();
                                controller.checkReferralData(
                                    controller.referalCode.value);
                              }
                            }
                          },
                          child: Obx(() => Text(
                                // If referral is applied and it's not own referral, show "Applied"
                                (controller.isReferralApplied.value &&
                                        !controller.isOwnReferral.value)
                                    ? "Applied"
                                    : "Apply",
                                style: const TextStyle(color: Colors.white),
                              )).centered(),
                        ),
                      )
                    ],
                  ),
                  // Error or success message
                  Obx(() {
                    if (controller.isReferralApplied.value &&
                        !controller.isOwnReferral.value) {
                      return Text(
                        controller.referralErrorMessage.value,
                        style: const TextStyle(color: Colors.green),
                      ).pOnly(top: 8);
                    } else if (controller.isOwnReferral.value) {
                      return const Text(
                        "Own referral code cannot be used",
                        style: TextStyle(color: Colors.red),
                      ).pOnly(top: 8);
                    } else if (controller.referralErrorMessage.isNotEmpty) {
                      return Text(
                        controller.referralErrorMessage.value,
                        style: const TextStyle(color: Colors.red),
                      ).pOnly(top: 8);
                    } else {
                      return const SizedBox.shrink();
                    }
                  }),
                  // Referral discount (hide when own referral is used)
                  Obx(() {
                    if (!controller.isOwnReferral.value &&
                        controller.isReferralApplied.value) {
                      return buildRow('Referral Discount',
                          "Rs. ${controller.referralDiscountAmount.value}");
                    } else {
                      return const SizedBox.shrink();
                    }
                  })
                ],
              ),
            )),

        buildRow('Course Price', "Rs. ${controller.arguments[3]}" ?? ""),

        Obx(() {
          return controller.isCouponApplied.value != true
              ? const SizedBox()
              : buildRow('Coupon Discount', "Rs. ${discountPercentage}");
        }),
      ],
    );
  }

  buildAppbar() {
    return AppBar(
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //Image.asset(
          //  Assets.images.headerLogo.path,
          //  height: 40,
          //  width: 110,
          //  fit: BoxFit.contain,
          //),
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
          controller.correctReferralCode.clear();
          controller.correctCouponCode.clear();
        },
      ),
    );
  }

  Widget buildRow(text, cost) {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: AppStyle.txtPoppinsSemiBold16Black,
          ),
          60.widthBox,
          Text(
            cost,
            style: TextStyle(overflow: TextOverflow.ellipsis),
          )
        ],
      ),
    );
  }
}
