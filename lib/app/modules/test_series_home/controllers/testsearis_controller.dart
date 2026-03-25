import 'dart:developer';

import 'package:exam_prep_tool/app/data/irepositry/icourses_repo.dart';
import 'package:exam_prep_tool/app/data/irepositry/ipayments_repo.dart';
import 'package:exam_prep_tool/app/data/modal/buycourses_modal.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/weekley_testSeries_modal.dart';
import 'package:exam_prep_tool/app/data/modal/vidio_lecturesresponse/vidio_lecturesresponse.dart';
import 'package:exam_prep_tool/app/data/repositry/courses_repo.dart';
import 'package:exam_prep_tool/app/data/repositry/payments_repo.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/livetestseries_mixin.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TestsearisController extends GetxController
    with SingleGetTickerProviderMixin, TestSeriesMixin {
  final PaymentsRepo purchasesCourse = VerfypaymentRepoImpl();
  final CourseRepo repositry = CoursesRepoIml();

  var selectedTestSeries = Rxn<Testseries>();
  var selectedFilter = 'All'.obs;
  var isTestStarted = false.obs;
  var selectedIndex = 1.obs;
  var tabIndex = 0.obs;
  var selectedUrl = ''.obs;
  var testStates = <int, bool>{}.obs;
  final userdetais = <CourseSub>[].obs;
  final allshowpdf = <Vidio>[].obs;
  final showpdf = <Vidio>[].obs;
  final subjectList = <String>[].obs;
  final pdfview = <String>[].obs;
  RxBool isVisible = false.obs;
  RxBool changesvlaue = false.obs;
  Rxn<CourseSub> seleectrdvalue = Rxn<CourseSub>();
  Rxn<String> seleectrdvalue1 = Rxn<String>();
  final GlobalKey dropdownKey = GlobalKey();
  TabController? tabController;

  @override
  void onInit() {
    super.onInit();
    weeklytest();
    tabController = TabController(length: 2, vsync: this);

    tabController!.addListener(() {
      if (tabController!.indexIsChanging) {
        tabIndex.value = tabController!.index;
        refreshTabData(tabController!.index);
      }
    });

    ever(selectedFilter, (_) => filterTestSeries());

    checkcourses();
  }

  void startTest() => isTestStarted.value = true;

  void updateTestState(int index, bool isStarted) =>
      testStates[index] = isStarted;

  String formatDateTime(String dateTimeString) {
    final parsedDate = DateTime.parse(dateTimeString);
    return DateFormat("dd-MM-yyyy hh:mm a").format(parsedDate);
  }

  void checkcourses() async {
    try {
      isLoading.value = true;
      var response =
          await purchasesCourse.checkCourseBuy(prefutils.getID().toString());
      if (response.data != null) {
        userdetais.value = response.data!.data ?? [];
        if (userdetais.isNotEmpty) {
          var course = userdetais.first;
          if (course.courseId?.exam?.id != null) {
            selectedid.value = course.courseId!.exam!.id.toString();
            await weeklytest();
          }
        }
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void refreshTabData(int index) {
    if (index == 0) {
      weeklytest();
    } else if (index == 1) {
      livetest();
    }
  }

  void updateSelectedIndex(int index) => selectedIndex.value = index;

  void setSelectedTestSeries(Testseries testData) =>
      selectedTestSeries.value = testData;

  @override
  void onClose() {
    tabController?.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
  }
}
