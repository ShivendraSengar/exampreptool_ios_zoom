import 'package:exam_prep_tool/app/data/irepositry/itestseries_repo.dart';
import 'package:exam_prep_tool/app/data/modal/Ept_Chalanges/get_analysis_modal.dart';
import 'package:exam_prep_tool/app/data/repositry/testseries_repo.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:get/get.dart';

class GetAnalysisPageController extends GetxController {
  // First dropdown
  var selectedItem = 'Course'.obs; // Default
  final selectedValues = ['Course', 'Subject'];

  // Subjects list
  final subjectList = [
    "Database Management System",
    "Theory Of Computation",
    "Computer Organization and Architecture",
  ];

  // Courses list (with id + name)
  final courseList = [
    {"id": "6524f13c128abf1d4e05e070", "name": "GATE"},
    {"id": "67f0ce1eab281012780be86d", "name": "Daily Test 2"},
  ];

  // Selected course or subject
  var selectedCourse = Rxn<Map<String, dynamic>>();
  var selectedSubject = RxnString();

  // Saved values for API or logic
  String? selectedCourseId;
  String? selectedSubjectName;

  void onCourseSelected(Map<String, dynamic>? course) {
    selectedCourse.value = course;
    selectedCourseId = course?['id'];
    print("✅ Course selected: ${course?['name']} | ID: $selectedCourseId");
  }

  void onSubjectSelected(String? subject) {
    selectedSubject.value = subject;
    selectedSubjectName = subject;
    print("✅ Subject selected: $selectedSubjectName");
  }

  // // Master data
  // var selectedItem = 'Course'.obs; // default selected value
  // final selectedvalues = ["Course", "Subject"];
  // // Subjects list
  // final subjectList = [
  //   "Database Management System",
  //   "Theory Of Computation",
  //   "Computer Organization and Architecture",
  // ];

  // // Course list (id + name)
  // final courseList = [
  //   {"id": "6524f13c128abf1d4e05e070", "name": "GATE"},
  //   {"id": "67f0ce1eab281012780be86d", "name": "Daily Test 2"},
  // ];

  // // Selected subject or course
  // var selectedSubject = RxnString();
  // var selectedCourse = Rxn<Map<String, dynamic>>();

  // charts
  var correct = 15.obs;
  var wrong = 5.obs;
  var notAttempted = 10.obs;

  int get total => correct.value + wrong.value + notAttempted.value;

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    // getAnalysisDetails();
  }

  final TestSeriesRepo repositry = TestSeriesRepoIMPL();
  var isLoading = false.obs;
  final PrefUtils prefutils = Get.find();
  final Rx<Data?> analysisData = Rx<Data?>(null);

  void getAnalysisSubjectDetails() async {
    try {
      isLoading(true);
      final response = await repositry.getAnalysis(
        'Bearer ${prefutils.getToken().toString()}',
        prefutils.getID().toString(), //userId
        "Computer Organization and Architechture", //Subject
        '', //couseId
      );

      if (response.data != null) {
        analysisData.value = response.data?.data;
        print('User rank: ${analysisData.value?.userRank}');
      } else {
        print('Failed to fetch data');
      }
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading(false);
    }
  }

  void getAnalysisCourseDetails() async {
    try {
      isLoading(true);
      final response = await repositry.getAnalysis(
        'Bearer ${prefutils.getToken().toString()}',
        prefutils.getID().toString(), //userId
        "", //Subject
        '67ea85999b330be97b6dd607', //couseId
      );

      if (response.data != null) {
        analysisData.value = response.data?.data;
        print('User rank: ${analysisData.value?.userRank}');
      } else {
        print('Failed to fetch data');
      }
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading(false);
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
