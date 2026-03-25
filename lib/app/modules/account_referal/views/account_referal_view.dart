import 'package:exam_prep_tool/app/modules/account_referal/views/account_referral_tab.dart';
import 'package:exam_prep_tool/app/modules/account_referal/views/subscription_referals.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/account_referal_controller.dart';

class AccountReferalView extends GetView<AccountReferalController> {
  const AccountReferalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.green], // Example gradient colors
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Scaffold(
              appBar: buildAppbar(),
              body: SizedBox(
                height: Get.height,
                child: Column(
                  children: [
                    "Account Referrals"
                        .toUpperCase()
                        .text
                        .textStyle(const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black))
                        .make(),
                    const SizedBox(height: 20),
                    Image.asset(
                      Assets.images.accountReferal
                          .path, // Provide the correct asset path
                      height: 140,
                      width: 180,
                      fit: BoxFit.fill,
                    ),
                    20.heightBox,
                    Container(
                      margin: const EdgeInsets.only(left: 10, right: 10),
                      width: 600,
                      height: 45,
                      decoration: BoxDecoration(
                        border: Border.all(width: 2, color: Colors.green),
                        borderRadius: BorderRadius.circular(25.0),
                        color: Vx.white,
                      ),
                      child: TabBar(
                        indicatorPadding: const EdgeInsets.all(0),
                        labelPadding: const EdgeInsets.all(0),
                        padding: const EdgeInsets.all(00),
                        //indicatorWeight: 2.0,
                        dividerHeight: 0,
                        indicator: BoxDecoration(
                          gradient: lineargrdient,
                          borderRadius: BorderRadius.circular(25.0),
                        ),
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.black,
                        tabs: [
                          Container(
                            alignment: Alignment.center,
                            child: const Tab(
                              text: "Acconut Referrals",
                            ),
                          ),
                          Container(
                            alignment: Alignment.center,
                            child: const Tab(
                              text: "Enrolled Referrals",
                            ),
                          ),
                        ],
                      ),
                    ).p(8).centered(),
                    // const SizedBox(height: 20),
                    const Expanded(
                      child: TabBarView(
                        children: [
                          // //////// Account  Referrals
                          AccountReferralTab(),

                          // //////// Subscription Referrals

                          SubscriptionReferals()
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )));
  }

  buildAppbar() {
    return AppBar(
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
        //s
        "Exam Prep Tool"
            .text
            .size(20)
            .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
            .color(Vx.white)
            .make(),
      ]),
      flexibleSpace: Container(
        decoration: BoxDecoration(gradient: lineargrdient),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          // // Get.back();
          Get.back();
        },
      ),
    );
  }
}
