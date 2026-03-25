import 'package:exam_prep_tool/app/data/irepositry/itestseries_repo.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/weekley_testSeries_modal.dart';
import 'package:exam_prep_tool/app/data/repositry/testseries_repo.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:get/get.dart';

mixin TestSeriesMixin on GetxController {
  final TestSeriesRepo repositry1 = TestSeriesRepoIMPL();
  final isLoading = false.obs;

  // Live & Weekly test series lists
  final testSeries = <Testseries>[].obs;
  final livetestSeries = <Testseries>[].obs;
  final filteredTestSeries = <Testseries>[].obs;

  final attemptedCount = 0.obs;
  final notAttemptedCount = 0.obs;

  var selectedSubject = "".obs;
  var selectedid = "".obs;

  PrefUtils get prefutils => Get.find();

// 🚀 Weekly Test API Call
  Future<void> weeklytest() async {
    // ❌ Do not proceed if courseId or subject is empty
    if (selectedid.value.trim().isEmpty) {
      print("⚠️ Cannot fetch weekly tests: Course ID or Subject is missing.");
      return;
    }

    try {
      isLoading.value = true;

      final response = await repositry1.weeklytestseries(
        selectedSubject.value,
        selectedid.value,
        prefutils.getID().toString(),
        "", // status empty for weekly
      );

      if (response.data != null) {
        testSeries.value = response.data!.data ?? [];
        filterTestSeries();
      }
    } catch (e) {
      print("❌ Error in fetchWeeklyTest: $e");
    } finally {
      isLoading.value = false;
    }
  }

// 🚀 Live Test API Call
  Future<void> fetchLiveTest() async {
    // ❌ Do not proceed if courseId is empty
    if (selectedid.value.trim().isEmpty) {
      print("⚠️ Cannot fetch live tests: Course ID is missing.");
      return;
    }

    try {
      isLoading.value = true;

      final response = await repositry1.weeklytestseries(
        "", // subject not required for live
        selectedid.value,
        prefutils.getID().toString(),
        "live",
      );

      if (response.data != null) {
        livetestSeries.value = response.data!.data ?? [];
      }
    } catch (e) {
      print("❌ Error in fetchLiveTest: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // // 🚀 Weekly Test API Call
  // Future<void> weeklytest() async {
  //   try {
  //     isLoading.value = true;

  //     final response = await repositry1.weeklytestseries(
  //       selectedSubject.value,
  //       selectedid.value,
  //       prefutils.getID().toString(),
  //       "", // status empty
  //     );

  //     if (response.data != null) {
  //       testSeries.value = response.data!.data ?? [];
  //       filterTestSeries();
  //     }
  //   } catch (e) {
  //     print("Error in fetchWeeklyTest: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  // 🚀 Live Test API Call
  Future<void> livetest() async {
    try {
      isLoading.value = true;

      final response = await repositry1.weeklytestseries(
        "",
        selectedid.value,
        prefutils.getID().toString(),
        "live", // status = live
      );

      if (response.data != null) {
        livetestSeries.value = response.data!.data ?? [];
      }
    } catch (e) {
      print("Error in fetchLiveTest: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ✅ Filter logic
  void filterTestSeries({String selectedFilter = "All"}) {
    final attempted = testSeries.where((t) => t.attempted == "yes").toList();
    final notAttempted =
        testSeries.where((t) => t.attempted == "notStarted").toList();

    attemptedCount.value = attempted.length;
    notAttemptedCount.value = notAttempted.length;

    if (selectedFilter == "yes") {
      filteredTestSeries.value = attempted;
    } else if (selectedFilter == "notStarted") {
      filteredTestSeries.value = notAttempted;
    } else {
      filteredTestSeries.value = testSeries.toList();
    }
  }
}
