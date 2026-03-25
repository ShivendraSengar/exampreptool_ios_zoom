import 'package:exam_prep_tool/app/data/irepositry/icourses_repo.dart';
import 'package:exam_prep_tool/app/data/modal/Referralmodal/check_referralcode_modal.dart';
import 'package:exam_prep_tool/app/data/repositry/courses_repo.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

mixin ReferralMixinPage {
  RxBool isLoading = false.obs;

  final arguments = Get.arguments;
  RxDouble paynum = 0.0.obs;
  final String url = 'https://devapi.exampreptool.com/api/payment/pay';
  final PrefUtils prefutils = Get.find();
  // Replace 'your_token_here' with the actual token value
  final String token = prefUtils.getToken().toString();
  var finalPrice = "".obs;
  final TextEditingController correctCouponCode = TextEditingController();
  final CourseRepo repository1 = CoursesRepoIml();

  final checkreferal = <CheckReferaldata>[].obs;
  // Define reactive variables
  RxInt coursePrice = 0.obs;
  RxInt couponDiscount = 0.obs;
  RxDouble discountPercentage = 0.0.obs;
  RxDouble finalCost = 0.0.obs;

  var isReferralApplied = false.obs;
  var isOwnReferral = false.obs;
  var referralErrorMessage = ''.obs;
  var referalCode = ''.obs;
  // var referralDiscountAmount = 0.obs;
  TextEditingController correctReferralCode = TextEditingController();

  // var referalCode = ''.obs;
  //   var referralErrorMessage = ''.obs;
  RxDouble ReferaldiscountPercentage = 0.0.obs;
  RxDouble referralDiscountAmount = 0.0.obs;
  // var isReferralApplied = false.obs;

  // cupon Applied
  var couponCode = ''.obs;
  var isCouponApplied = false.obs;

  // Reactive variables to control visibility
  var showCouponSection = true.obs;
  var showReferralSection = true.obs;

  // Methods to toggle visibility
  void toggleCouponSection() {
    showCouponSection.value = !showCouponSection.value;
  }

  void toggleReferralSection() {
    showReferralSection.value = !showReferralSection.value;
  }

  Future<void> checkReferralData(String id) async {
    print("Referral code: $referalCode");

    isLoading.value = true;
    final response = await repository1.checkreferrallist(
      id,
      prefUtils.getID().toString(),
      'Bearer ${prefutils.getToken().toString()}',
    );

    if (response.data != null) {
      if (response.data!.success!) {
        checkreferal.value = response.data!.data ?? [];
        ReferaldiscountPercentage.value = calculateFinalAmount(
            checkreferal.first.referralDiscount!.toDouble());

        // Mark referral as applied
        // isReferralApplied.value = true;
        isOwnReferral.value = false;
        isReferralApplied.value = true;
        // Clear any error message
        updateFinalAmount(ReferaldiscountPercentage.value);
      } else {
        // Own referral error case
        showToastMessage('${response.data!.message.toString()}', "");
        referralErrorMessage.value =
            response.data!.message ?? 'Invalid referral code';
        isOwnReferral.value = true;

        isReferralApplied.value = false;
        updateFinalAmount(coursePrice.value.toDouble());
      }
    } else {
      // General API error message
      showToastMessage('${response.data!.message.toString()}', "");
      referralErrorMessage.value =
          response.data!.message ?? "This referralId doesn't exist!";
      updateFinalAmount(coursePrice.value.toDouble());
    }

    isLoading.value = false;
  }

//   // cupon Applied
  // Function to calculate the final amount after subtracting referral discount
  double calculateFinalAmount(double referralDiscount) {
    // Get the initial amount (replace this with your actual calculation)
    int parsedCoursePrice = int.tryParse(arguments[3]) ?? 0;
    print("final amountt${coursePrice.value}");

    // Assign values to reactive variables
    coursePrice.value = parsedCoursePrice;

    final initialAmount = coursePrice.value;

    // Subtract the referral discount from the initial amount
    final referralAmount = (referralDiscount / 100) * coursePrice.value;
    print('ReferalAmont${referralAmount}');
    referralDiscountAmount.value = referralAmount;

    ReferaldiscountPercentage.value = initialAmount - referralAmount;
    // Ensure the final amount is non-negative
    return ReferaldiscountPercentage.value >= 0
        ? ReferaldiscountPercentage.value
        : 0;
  }

  void updateFinalAmount(double finalAmount) {
    ReferaldiscountPercentage.value.toInt();
  }

  void calculateCost() {
    // Assuming you've fetched and set coursePriceString and couponDiscountString

    // Convert strings to integers
    int parsedCoursePrice = int.tryParse(arguments[3]) ?? 0;
    int parsedCouponDiscount = int.tryParse(arguments[9]) ?? 0;

    // Assign values to reactive variables
    coursePrice.value = parsedCoursePrice;
    couponDiscount.value = parsedCouponDiscount;

    // Calculate discount percentage
    discountPercentage.value = (couponDiscount.value / 100) * coursePrice.value;

    // Calculate final cost after discount
    finalCost.value = coursePrice.value - discountPercentage.value;

    // Pass values to Razorpay or any other service
    // razorpayFunction(finalCost.value);
  }

//   // cupon Applied
  void togglereferral() {
    isReferralApplied.value = !isReferralApplied.value;
  }

  // Method to toggle the isCouponApplied variable
  void toggleCoupon() {
    isCouponApplied.value = !isCouponApplied.value;
  }
}
