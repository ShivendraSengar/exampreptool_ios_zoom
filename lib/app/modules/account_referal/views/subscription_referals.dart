import 'package:exam_prep_tool/app/modules/account_referal/controllers/account_referal_controller.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:velocity_x/velocity_x.dart';

class SubscriptionReferals extends GetView<AccountReferalController> {
  const SubscriptionReferals({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.isTrue) {
        return BuildShimmer(
          child: Column(children: List.generate(4, (_) => buildSkeltion())),
        );
      }

      final list = controller.subscriptionrefaraldatalist;
      if (list.isEmpty) {
        return const Center(child: Text("No Data"));
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 100),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final data = list[index];
          final int amount = data.amount ?? 0;
          final int referralPercent = data.referralEarn ?? 0;
          final referralAmount = (amount * referralPercent) / 100;
          final String formattedDate = data.createdAt is DateTime
              ? DateFormat('yyyy-MM-dd').format(data.createdAt as DateTime)
              : data.createdAt.toString();

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: cardcolor,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 5.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                buildCard("Name", data.userId?.name ?? ""),
                buildCard(
                    "Email", controller.obscureEmail(data.userId?.email ?? "")),
                buildCard("Amount Paid", "Rs. $amount"),
                buildCard("Referral Amount", "Rs. $referralAmount"),
                buildCard(
                    "Payment Status", data.referralTransferred.toString()),
                buildCard("Date", formattedDate),
              ],
            ),
          );
        },
      );
    });
  }

  Widget buildCard(String label, String value) {
    return SizedBox(
      height: 60,
      child: Card(
        elevation: 3,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: AppStyle.txtPoppinsMedium14Gray90002),
              8.widthBox,
              SizedBox(
                width: 150,
                child: Text(
                  value,
                  style: AppStyle.txtPoppinsMedium14Gray90002,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
