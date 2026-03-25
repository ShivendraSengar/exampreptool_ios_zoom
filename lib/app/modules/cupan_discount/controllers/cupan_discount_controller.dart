import 'dart:convert';
import 'dart:developer';
import 'package:exam_prep_tool/app/data/irepositry/icourses_repo.dart';
import 'package:exam_prep_tool/app/data/irepositry/ipayments_repo.dart';
import 'package:exam_prep_tool/app/data/modal/payments_modal.dart';
import 'package:exam_prep_tool/app/data/params/paramspayments.dart';
import 'package:exam_prep_tool/app/data/repositry/courses_repo.dart';
import 'package:exam_prep_tool/app/data/repositry/payments_repo.dart';
import 'package:exam_prep_tool/app/modules/cupan_discount/controllers/referal_mixins.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as https;
import 'package:intl/intl.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
//import 'package:razorpay_web/razorpay_web.dart';

class CupanDiscountController extends GetxController with ReferralMixinPage {
  final arguments = Get.arguments;
  RxDouble paynum = 0.0.obs;
  final String url = 'https://devapi.exampreptool.com/api/payment/pay';
  final PrefUtils prefutils = Get.find();
  // Replace 'your_token_here' with the actual token value
  final String token = prefUtils.getToken().toString();
  var finalPrice = "".obs;
  late Razorpay razorpay;
  final PaymentsRepo repositry = VerfypaymentRepoImpl();
  final TextEditingController correctCouponCode = TextEditingController();
  final CourseRepo repository1 = CoursesRepoIml();

  var orderId = "";
  var getrecipt = "";
  var signature = "".obs;
  var razorpaymentid = "".obs;
  final getdata = Get.arguments;
  RxBool isLoading = false.obs;
  PaymentsData? paymentsData;

  var amount = 0.obs;
  var image = "".obs;
  var name = "".obs;
  var number = 0.obs;
  var cost = 0.obs;
  var durationInMonths = 0.obs;
  var description = "".obs;
  var id = "".obs;
  var courseType = "".obs;
  var offerid = "".obs;
  var vaildDate = "".obs;
  var discountPercent = "".obs;

  // void fetchData() {
  //   final getdata = Get.arguments;
  //   if (getdata != null && getdata is List && getdata.length > 12) {
  //     amount = getdata[3];
  //   } else {
  //     amount = 0.obs;
  //   }
  // }
  // ///set final cost afete discount
  // Define variables to hold the values
  // Rx variable to hold the final cost
  var finalCostdata = 0.obs;

  //  Date timeparsing
  String? formatDate(String? dateString) {
    if (dateString == null) {
      return null; // or return an appropriate default value
    }
    DateTime? date = DateTime.tryParse(dateString);
    if (date == null) {
      return null; // or return an appropriate default value
    }
    String formattedDate = DateFormat("MMM dd, yyyy").format(date);
    return formattedDate;
  }

  @override
  void onInit() {
    razorpay = Razorpay(); // 🔄 ensure it's created regardless
    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWallet);

    super.onInit();
    calculateCost();
    final arguments = Get.arguments;

    // if (arguments != null && arguments is List && arguments.length >= 8) {
    //   final image = arguments[0];
    //   final name = arguments[1];
    //   final number = arguments[2];
    //   final cost = arguments[3];
    //   //(amount.value * 100).toString(),
    //   final durationInMonths = arguments[4];
    //   final description = arguments[5];
    //   final id = arguments[6];
    //   final courseType = arguments[7];
    //   final offerid = arguments[8];
    //   final vaildDate = arguments[9];
    //   final discountPercent = arguments[10];
    if (arguments != null && arguments is List && arguments.length >= 11) {
      image.value = arguments[0].toString();
      name.value = arguments[1].toString();
      number.value = int.tryParse(arguments[2].toString()) ?? 0;
      cost.value = int.tryParse(arguments[3].toString()) ?? 0;
      durationInMonths.value = int.tryParse(arguments[4].toString()) ?? 0;
      description.value = arguments[5].toString();
      id.value = arguments[6].toString(); // ✅ Assign to Rx
      courseType.value = arguments[7].toString();
      offerid.value = arguments[8].toString();
      vaildDate.value = arguments[9].toString();
      discountPercent.value = arguments[10].toString();

      print('Name: $name');
      print("id${prefutils.getID()}");
      print("token ${prefutils.getToken()}");
      print('Image: $image');
      print('Name: $name');
      print('Number: $number');
      print('Cost: $cost');
      print('Duration: $durationInMonths months');
      print('Description: $description');
      print(' Course ID: $id');
      print('Course Type: $courseType');
      print('offerid: $orderId');

      //  amount.value = int.parse(getdata[3].toString());

      print("Enrolled ${amount.value * 100}");
    }

    void paymentPay() async {
      isLoading.value = true;
      final String amountValue = (isCouponApplied.value
              ? finalCost.value * 100
              : coursePrice.value * 100)
          .toString();

      try {
        final params = Paramspayments()
          ..amount = amountValue.toString()
          ..courseId = id.toString()
          ..currency = currencyin
          ..notes = purchase
          ..type = courseType.toString()
          ..userId = prefutils.getID()
          ..referralId = correctReferralCode.text.toString();

        final response = await repositry.payments(
          params,
          'Bearer ${prefutils.getToken().toString()}',
        );
        if (response.data != null) {
          paymentsData == response.data!.data ?? Payments();
          print(paymentsData!.amount.toString());
        }
      } catch (e) {
        log(e.toString());
      }
    }
  }

  verify() async {
    isLoading.value = true;
    try {
      print("CourseId= ${id.toString()}");
      final requestBody = {
        'courseId': id.toString(),
        "durationInMonths": durationInMonths.toString(),
        'courseType': courseType.toString(),
        'userId': prefutils.getID(),
        'razorpay_order_id': orderId.toString(),
        "razorpay_payment_id": razorpaymentid.value.toString(),
        "razorpay_signature": signature.value.toString(),
        "mode": "online"
      };
      final response = await https.post(
        Uri.parse('https://devapi.exampreptool.com/api/payment/purchase'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode(requestBody),
      );
      if (response.statusCode == 200) {
        Get.toNamed(Routes.COURSE_SCREEN);

        print("Response ${response.body}");

        showToastMessage('Success', 'Payment message sent successfully');
      } else {
        print('Verify Error: ${response.statusCode}, ${response.body}');
        showToastMessage('Error', 'An error occurred during payment.');
      }
    } catch (e) {
      print('Error: $e');
      showToastMessage('Error', 'An error occurred during payment.');
    } finally {
      isLoading.value = false;
    }
  }

  void paymentGetId() async {
    isLoading.value = true;
    try {
      // Calculate the final amount based on coupon and referral conditions
      double amountValue;
      if (isCouponApplied.value && !isReferralApplied.value) {
        amountValue = finalCost.value;
      } else if (!isCouponApplied.value && isReferralApplied.value) {
        amountValue = ReferaldiscountPercentage.value
            .toDouble(); // Adjust calculation as needed
      } else if (isCouponApplied.value && isReferralApplied.value) {
        amountValue =
            finalCost.value; // Assuming finalCost includes both discounts
      } else {
        amountValue = coursePrice.value.toDouble();
      }
      amount.value = (amountValue * 100).toInt();
      // Convert amount to string and multiply by 100 to get the value in cents/paisa
      final String amountStr = (amountValue * 100).toString();

      // Prepare the request body
      final Map<String, dynamic> requestBody = {
        'amount': amountStr,
        'courseId': arguments[6].toString(),
        'currency': currencyin,
        'type': courseType.toString(),
        'userId': prefutils.getID(),
        'notes': purchase,
        'referralId': correctReferralCode.text.toString()
      };

      // Make the POST request
      final response = await https.post(
        Uri.parse('https://devapi.exampreptool.com/api/payment/pay'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      // Handle the response
      if (response.statusCode == 200) {
        final dynamic responseData = jsonDecode(response.body);

        if (responseData is Map<String, dynamic>) {
          final String paymentId = responseData['data']['id'].toString();
          orderId = paymentId;
          print('orderId: $orderId');

          // Call the payment processing function
          openGateway(paymentId);
          print("Response Payment pay Api : ${response.body}");

          // Optionally, show a success message
          // showToastMessage('Success', 'Payment message sent successfully');
        }
      } else {
        print('Error: ${response.statusCode}, ${response.body}');
        showToastMessage('Error', 'An error occurred during payment.');
      }
    } catch (e) {
      print('Error: $e');
      showToastMessage('Error', 'An error occurred during payment.');
    } finally {
      isLoading.value = false;
    }
  }

  void openGateway(String id) {
    var options = {
      'key': keyId,
      'amount': (amount.value),
      'name': 'Aquad Software',
      'order_id': id,
      'description': 'Education',
      'timeout': 300,
      'prefill': {
        'contact': '9123456789',
        'email': 'ary@example.com',
      }
    };

    try {
      razorpay.open(options);
    } catch (e) {
      log('Error: $e');
    }
  }

  void handlePaymentSuccess(PaymentSuccessResponse response) {
    /*
  * PaymentSuccessResponse contains:
  * - paymentId
  * - orderId
  * - signature
  */

    // Store values in variables or Rx
    razorpaymentid.value = response.paymentId.toString();
    signature.value = response.signature.toString();

    // Log each part clearly
    log("✅ Payment Success");
    log("📦 Payment ID: ${response.paymentId}");
    log("📦 Order ID: ${response.orderId}");
    log("📦 Signature: ${response.signature}");

    // You can also print as JSON-style for backend verification
    final Map<String, dynamic> paymentData = {
      'razorpay_payment_id': response.paymentId,
      'razorpay_order_id': response.orderId,
      'razorpay_signature': response.signature,
    };

    print("🧾 Payment Response: ${jsonEncode(paymentData)}");

    // Call your verify method
    verify();
  }

  void handlePaymentError(PaymentFailureResponse response) {
    showToastMessage("Payment Failed", response.message ?? 'Unknown error');
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    showToastMessage("External Wallet", response.walletName ?? 'Selected');
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    razorpay.clear();
    super.onClose();
  }
}
