import 'package:exam_prep_tool/app/modules/cupan_discount/views/cupan_header_view.dart';
import 'package:exam_prep_tool/app/modules/privacy_policypage/views/privacy_policypage_view.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';
import '../controllers/cupan_discount_controller.dart';

class CupanDiscountView extends GetView<CupanDiscountController> {
  const CupanDiscountView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(),
      body: Center(
        child: Container(
          width: 800,
          alignment: Alignment.topCenter,
          height: Get.height,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: SingleChildScrollView(
                  child: Container(
                width: 600,
                child: Column(
                  children: [
                    const CupanHeaderView(),

                    5.heightBox,

                    // If the coupon is applied, show the final cost; otherwise, show the course price

                    // Course price
                    15.heightBox,
                    const Divider(
                      height: 3,
                      color: Vx.black,
                    ),

                    15.heightBox,
                    // buildRow('Final Cost', 'Rs. $finalCost'),
                    Obx(() {
                      final enteredReferralCode =
                          controller.correctReferralCode.text;
                      final storedReferralCode =
                          controller.prefutils.getreferralcode();

                      double totalAmount;

                      // Retrieve and parse the base price from arguments
                      final basePrice =
                          double.tryParse(controller.arguments[3].toString()) ??
                              0.0;

                      // Check if referral code matches the stored referral code
                      if (controller.isReferralApplied.value &&
                          enteredReferralCode == storedReferralCode) {
                        totalAmount = basePrice;
                        return buildRow(
                            'Total Amount', "Rs. ${totalAmount.toString()}");
                      }
                      // Check if neither coupon nor referral code is applied
                      else if (!controller.isCouponApplied.value &&
                          !controller.isReferralApplied.value) {
                        totalAmount = basePrice; // Base price
                        return buildRow(
                            'Total Amount', "Rs. ${totalAmount.toString()}");
                      }
                      // Check if only coupon code is applied
                      else if (controller.isCouponApplied.value &&
                          !controller.isReferralApplied.value) {
                        totalAmount = controller.finalCost.value ??
                            0.0; // Price after coupon discount
                        return buildRow(
                            'Total Amount', "Rs. ${totalAmount.toString()}");
                      }
                      // Check if only referral code is applied
                      else if (!controller.isCouponApplied.value &&
                          controller.isReferralApplied.value) {
                        totalAmount = controller.ReferaldiscountPercentage.value
                            .toDouble(); // Price after referral discount
                        return buildRow(
                            'Total Amount', "Rs. ${totalAmount.toString()}");
                      }
                      // Check if both coupon and referral code are applied
                      else {
                        totalAmount = controller.finalCost.value ??
                            0.0; // Price after combined discounts
                        return buildRow(
                            'Total Amount', "Rs. ${totalAmount.toString()}");
                      }
                    }),

                    20.heightBox,
                    Container(
                      height: 55,
                      width: 600,
                      decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 39, 145, 43),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          15.widthBox,
                          Obx(() {
                            double totalAmount;
                            final enteredReferralCode =
                                controller.correctReferralCode.text;
                            final storedReferralCode =
                                controller.prefutils.getreferralcode();

                            // Retrieve and parse the base price from arguments
                            final basePrice = double.tryParse(
                                    controller.arguments[3].toString()) ??
                                0.0;

                            // Check if referral code matches the stored referral code
                            if (controller.isReferralApplied.value &&
                                enteredReferralCode == storedReferralCode) {
                              totalAmount = basePrice;
                            } else if (!controller.isCouponApplied.value &&
                                !controller.isReferralApplied.value) {
                              totalAmount = double.tryParse(
                                      controller.arguments[3].toString()) ??
                                  0.0;
                            } else if (controller.isCouponApplied.value &&
                                !controller.isReferralApplied.value) {
                              totalAmount =
                                  controller.finalCost.value.toDouble() ?? 0.0;
                            } else if (!controller.isCouponApplied.value &&
                                controller.isReferralApplied.value) {
                              totalAmount = controller
                                  .ReferaldiscountPercentage.value
                                  .toDouble();
                            } else {
                              totalAmount =
                                  controller.finalCost.value.toDouble() ?? 0.0;
                            }

                            // Assigning the calculated totalAmount to controller.paynum
                            controller.paynum.value = totalAmount;

                            return Text(
                              "Rs. $totalAmount",
                              style: AppStyle.txtPoppinsSemiBold14White90002,
                            );
                          }),
                          // Text("Rs. $finalCost",style: AppStyle.txtPoppinsSemiBold14White90002,),
                          Container(
                              alignment: Alignment.center,
                              height: 30,
                              width: 160,
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  border: Border.all(
                                      width: 1, color: Colors.white)),
                              child: Text(
                                'Proceed To Pay'.toUpperCase(),
                                style: AppStyle.txtPoppinsSemiBold14White90002,
                              )).p(0).onTap(() {
                            print(
                                "token${controller.prefutils.getToken().toString()}");
                            print(
                                "user id${controller.prefutils.getID().toString()}");
                            print(
                                "pay amount${controller.paynum.value.toString()}");
                            print("course id${controller.arguments[6]}");
                            print("course type${controller.arguments[4]}");
                            print("Time duration${controller.arguments[7]}");
                            print("Time duration${controller.orderId}");

// onpage submiss in one page  window page

                            //   List<dynamic> arguments = [
                            //  controller.   paynum.value.toString(),
                            //   controller.   arguments[6],
                            //     controller. arguments[7],
                            //    controller.  arguments[4],
                            //     // other arguments if needed
                            //   ];
                            //  controller.  paymentGetId(context, arguments);
// for going new page get paymeny

                            //  Get.toNamed(
//   Routes.RAZOR_PAY_WINDOW,
//   arguments: [
//     controller.paynum.value.toString(),
//     controller.arguments[6],
//     controller.arguments[7],
//     controller.arguments[4]
//   ],
// );

// // Call the function after navigation
                            //   controller.paymentGetId();
                            //   controller.correctCouponCode.clear();
                            //   controller.correctReferralCode.clear();
                            // }),
                            // controller.openCheckout();
                            controller.paymentGetId();
                          })
                        ],
                      ).p(8),
                    ),
                    20.heightBox,
                    // ElevatedButton(
                    //     onPressed: () {
                    //       Get.toNamed(Routes.INAPPPURCHASE);
                    //     },
                    //     child: Text("InApp Pay"))
                  ],
                ).w(800),
              )),
            ),
          ),
        ),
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
            style: const TextStyle(overflow: TextOverflow.ellipsis),
          )
        ],
      ),
    );
  }
}
