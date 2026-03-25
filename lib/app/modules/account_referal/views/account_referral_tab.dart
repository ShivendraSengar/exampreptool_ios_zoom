import 'package:exam_prep_tool/app/modules/account_referal/controllers/account_referal_controller.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AccountReferralTab extends GetView<AccountReferalController> {
  const AccountReferralTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.isTrue) {
        return BuildShimmer(
          child: Column(children: List.generate(4, (_) => buildSkeltion())),
        );
      }

      if (controller.refaraldatalist.isEmpty) {
        return const Center(
          child: Text("No data", style: TextStyle(fontSize: 16)),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.only(bottom: 100),
        itemCount: controller.refaraldatalist.length,
        itemBuilder: (context, index) {
          final data = controller.refaraldatalist[index];
          final formattedDate =
              DateFormat('yyyy-MM-dd').format(data.createdAt!);

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
                buildCard("Name", data.name ?? ""),
                buildCard("Email", controller.obscureEmail(data.email ?? "")),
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
          padding: const EdgeInsets.symmetric(horizontal: 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: AppStyle.txtPoppinsMedium14Gray90002),
              SizedBox(
                width: 150,
                child: Text(
                  value,
                  style: AppStyle.txtPoppinsMedium14Gray90002,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// class AccountReferralTab extends GetView<AccountReferalController> {
//   const AccountReferralTab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           Obx(() {
//             return controller.isLoading.isTrue
//                 ? BuildShimmer(
//                     child: Column(
//                       children: [
//                         buildSkeltion(),
//                         buildSkeltion(),
//                         buildSkeltion(),
//                         buildSkeltion(),
//                       ],
//                     ),
//                   )
//                 : Container(
//                     height: Get.height,
//                     width: 600,
//                     child: controller.refaraldatalist.isEmpty
//                         ? Container(
//                             alignment: Alignment.center,
//                             height: 60,
//                             child: const Text("No data"),
//                           )
//                         : Expanded(
//                             child: ListView.builder(
//                               shrinkWrap: true,
//                               scrollDirection: Axis.vertical,
//                               itemCount: controller.refaraldatalist.length,
//                               itemBuilder: (context, index) {
//                                 var data = controller.refaraldatalist[index];
//                                 String formattedDate = DateFormat('yyyy-MM-dd')
//                                     .format(data.createdAt!);

//                                 return Container(
//                                   margin: const EdgeInsets.symmetric(
//                                       horizontal: 8, vertical: 10),
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 10, vertical: 25),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(20),
//                                     gradient: cardcolor,
//                                     boxShadow: const [
//                                       BoxShadow(
//                                         color: Colors
//                                             .black, // Set the shadow color here
//                                         blurRadius:
//                                             5.0, // Adjust the blur radius
//                                         spreadRadius:
//                                             0.0, // Adjust the spread radius
//                                         offset:
//                                             Offset(0, 2), // Adjust the offset
//                                       ),
//                                     ],
//                                   ),
//                                   child: Column(
//                                     children: [
//                                       buildCard("Name", data.name ?? ""),
//                                       buildCard(
//                                           "Email",
//                                           controller
//                                               .obscureEmail(data.email ?? "")),
//                                       buildCard(" Date", formattedDate ?? ""),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ).marginOnly(bottom: 350),
//                           ),
//                   );
//           }),
//         ],
//       ),
//     );
//   }

//   Widget buildCard(text, title) {
//     return SizedBox(
//       height: 60,
//       //width: 300,
//       child: Card(
//         elevation: 3,
//         color: Colors.white,
//         clipBehavior: Clip.antiAliasWithSaveLayer,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(30),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             4.widthBox,
//             Container(
//               alignment: Alignment.center,
//               //decoration: BoxDecoration(color: Vx.white),
//               child: Text(
//                 text,
//                 style: AppStyle.txtPoppinsMedium14Gray90002,
//               ),
//             ),
//             8.widthBox,
//             Container(
//               width: 150,
//               alignment: Alignment.centerLeft,
//               //decoration: BoxDecoration(color: Vx.white),
//               child: Text(
//                 title,
//                 style: AppStyle.txtPoppinsMedium14Gray90002,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ).paddingSymmetric(horizontal: 3),
//           ],
//         ).paddingSymmetric(horizontal: 7),
//       ),
//     );
//   }
// }