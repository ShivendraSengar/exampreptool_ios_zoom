// import 'package:get/get.dart';
// import 'dart:async';
// import 'package:in_app_purchase/in_app_purchase.dart';

// class InapppurchaseController extends GetxController {
//   final InAppPurchase _iap = InAppPurchase.instance;
//   late StreamSubscription<List<PurchaseDetails>> _subscription;

//   var isAvailable = false.obs;
//   var products = <ProductDetails>[].obs;
//   var isLoading = false.obs;

//   // ✅ CORRECT PRODUCT ID
//   final localProducts = [
//     {"id": "examprepMonthly", "name": "Education Subscription", "price": "₹200"}
//   ];

//   @override
//   void onInit() {
//     super.onInit();
//     print("🔄 Initializing In-App Purchase Controller");
//     initStoreInfo();
//     _setupPurchaseListener();
//   }

//   void _setupPurchaseListener() {
//     final purchaseUpdated = _iap.purchaseStream;
//     _subscription = purchaseUpdated.listen(
//       _handlePurchaseUpdates,
//       onError: (error) {
//         print("❌ Purchase Stream Error: $error");
//       },
//     );
//   }

//   Future<void> initStoreInfo() async {
//     isLoading.value = true;
//     try {
//       print("🔍 Checking IAP availability...");
//       isAvailable.value = await _iap.isAvailable();

//       if (!isAvailable.value) {
//         print("❌ IAP Not Available");
//         Get.snackbar(
//             "IAP Not Available", "Please use real iOS device for testing");
//         return;
//       }

//       print("✅ IAP is available");
//       print("🛒 Using READY PRODUCT: examprepMonthly");
//       await _loadProducts();
//     } catch (e) {
//       print("❌ Init Error: $e");
//       Get.snackbar("Error", "Failed to initialize: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> _loadProducts() async {
//     final productIds = {'examprepMonthly'};
//     print("🌐 Network Test - Loading Product: $productIds");

//     try {
//       // Different approach try karein
//       ProductDetailsResponse response =
//           await _iap.queryProductDetails(productIds);

//       print("""
//     🔍 DETAILED ANALYSIS:
//     • StoreKit Available: ${await _iap.isAvailable()}
//     • Products Found: ${response.productDetails.length}
//     • Not Found: ${response.notFoundIDs}
//     • Error: ${response.error?.message}
//     • Error Code: ${response.error?.code}
//     • Error Source: ${response.error?.source}
//     """);

//       if (response.notFoundIDs.contains('examprepMonthly')) {
//         print("""
//       ❌ PRODUCT NOT PROPAGATED TO APPLE SERVERS
      
//       REASONS:
//       1. 🕐 Apple processing incomplete (1-24 hours)
//       2. 🌐 Network blocking App Store
//       3. 📱 Device cache issue
//       4. 🔄 App needs to be submitted with version
      
//       QUICK FIXES:
//       • Mobile Data use karein (WiFi band karein)
//       • Device restart karein
//       • App delete & reinstall karein
//       • 2-3 hours wait karein
//       """);
//       }
//     } catch (e) {
//       print("❌ Deep Analysis Error: $e");
//     }
//   }

//   Future<void> buyProduct(String productId) async {
//     try {
//       if (products.isEmpty) {
//         Get.snackbar("Error", "Product not loaded yet");
//         return;
//       }

//       final product = products.firstWhere((p) => p.id == productId);
//       print("🛒 Starting purchase: ${product.id} - ${product.title}");

//       final purchaseParam = PurchaseParam(productDetails: product);

//       // ✅ Product Consumable hai, isliye buyConsumable use karein
//       await _iap.buyConsumable(purchaseParam: purchaseParam);
//     } catch (e) {
//       print("❌ Purchase Error: $e");
//       Get.snackbar("Error", "Failed to purchase: $e");
//     }
//   }

//   void _handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
//     print("🔄 Processing ${purchases.length} purchase updates");

//     for (var purchase in purchases) {
//       print("📦 Purchase: ${purchase.productID}, Status: ${purchase.status}");

//       if (purchase.status == PurchaseStatus.purchased) {
//         print("✅ Purchase successful: ${purchase.productID}");
//         Get.snackbar("Success", "Purchase completed successfully!");

//         // ✅ COMPLETE THE PURCHASE
//         if (purchase.pendingCompletePurchase) {
//           await _iap.completePurchase(purchase);
//           print("🎉 Purchase finalized");
//         }

//         // ✅ Monthly subscription benefits provide karein
//         _provideMonthlyBenefits();
//       } else if (purchase.status == PurchaseStatus.error) {
//         print("❌ Purchase failed: ${purchase.error?.message}");
//         Get.snackbar("Error", "Purchase failed: ${purchase.error?.message}");
//       } else if (purchase.status == PurchaseStatus.pending) {
//         print("⏳ Purchase pending: ${purchase.productID}");
//       }
//     }
//   }

//   void _provideMonthlyBenefits() {
//     print("🎁 Providing monthly subscription benefits");
//     // Yahan aap monthly subscription ke benefits activate karein
//     // Example: Premium features unlock karna, ads remove karna, etc.

//     Get.snackbar("Success",
//         "Monthly subscription activated! Premium features unlocked.");
//   }

//   // Restore purchases method (optional)
//   Future<void> restorePurchases() async {
//     try {
//       print("🔄 Restoring purchases...");
//       await _iap.restorePurchases();
//       Get.snackbar("Info", "Restoring purchases...");
//     } catch (e) {
//       print("❌ Restore Error: $e");
//       Get.snackbar("Error", "Failed to restore purchases");
//     }
//   }

//   @override
//   void onClose() {
//     _subscription.cancel();
//     print("🔚 In-App Purchase Controller closed");
//     super.onClose();
//   }
// }
