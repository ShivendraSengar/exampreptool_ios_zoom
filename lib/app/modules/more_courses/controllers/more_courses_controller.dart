import 'dart:developer';
import 'package:exam_prep_tool/app/data/irepositry/icourses_repo.dart';
import 'package:exam_prep_tool/app/data/modal/categories_filterdata.dart';
import 'package:exam_prep_tool/app/data/modal/course.dart';
import 'package:exam_prep_tool/app/data/repositry/courses_repo.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MoreCoursesController extends GetxController {
  final courdata = <Datum>[].obs;

  final PrefUtils prefutils = Get.find();
  final CourseRepo repositry = CoursesRepoIml();
  RxBool isLoading = false.obs;
  var ispuchased = ''.obs;
  final purchasedItemCount = 0.obs;
   String? myVariable;
  bool isDiscountValid(DateTime? validity) {
    if (validity == null) {
      // If no validity date is provided, consider it as valid.
      return true;
    }
    // Check if the current date is before the validity date.
    return DateTime.now().isBefore(validity);
  }

// //////////////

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

int? getDaysUntilDate(DateTime? targetDate) {
  if (targetDate == null) {
    return null;
  }
  DateTime currentDate = DateTime.now();
  Duration difference = targetDate.difference(currentDate);
  return difference.inDays;
}

  void removePurchasedCourses() {
    courdata.removeWhere((coursedetails) => coursedetails.purchased == "yes");
  }

  getList() async {
    isLoading.value = true;

    try {
      final response = await repositry.getcourses(prefutils.getID().toString(),"priority");
      if (response.data != null) {
        print("Number of courses: ${response.data!.data!.length}");

        courdata.value = response.data!.data ?? [];

        print("Number of purchased discount: ${courdata.first.discountPrice}");

        print("Number of purchased items in controller: ${purchasedItemCount}");
      } else {
        courdata.value = []; // or handle the null case in a different way
      }
      isLoading.value = false;
    } catch (e) {
      log("err $e");
      isLoading.value = false;
    }
  }

  // Method to get the length of purchased "yes" items
  int get purchasedYesLength =>
      courdata.where((course) => course.purchased == "yes").length;

  // Method to get the length of purchased "no" items
  int get purchasedNoLength =>
      courdata.where((course) => course.purchased == "no").length;

  // Example usage

  final filterlist = <FilterData>[].obs;
  var categoryId = Get.arguments;
  getFilterList() async {
    isLoading.value = true;

    // अगर arguments null या empty है तो prefutils ID use करो

    print("CategoryId${categoryId}");

    try {
      final response = await repositry.getFiltercategory(
        prefutils.getID().toString(), // user ID
        categoryId, // category ID
      );

      if (response.data != null) {
        print("filterlistdatat ${response.data!.data!.length}");
        filterlist.value = response.data?.data ?? [];
      } else {
        filterlist.value = [];
      }
    } catch (e) {
      log("err $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getList();
      getFilterList();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}