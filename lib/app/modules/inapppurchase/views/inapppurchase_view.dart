// import 'package:exam_prep_tool/app/modules/inapppurchase/controllers/inapppurchase_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class InapppurchaseView extends GetView<InapppurchaseController> {
//   const InapppurchaseView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("In-App Purchase (GetX)")),
//       body: Obx(() {
//         if (!controller.isAvailable.value) {
//           return Center(child: Text("Store not available"));
//         }

//         if (controller.localProducts.isEmpty) {
//           return Center(child: Text("No products"));
//         }

//         return ListView.builder(
//           itemCount: controller.localProducts.length,
//           itemBuilder: (context, index) {
//             final product = controller.localProducts[index];
//             return Card(
//               margin: EdgeInsets.all(10),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: ListTile(
//                 title: Text(product["name"]!),
//                 subtitle: Text("Address: ${product["address"]}"),
//                 trailing: Text(product["price"]!,
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 onTap: () {
//                   controller.buyProduct(product["id"]!);
//                 },
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }
