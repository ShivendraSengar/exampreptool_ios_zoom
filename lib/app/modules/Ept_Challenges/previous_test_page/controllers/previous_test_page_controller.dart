import 'package:exam_prep_tool/app/data/irepositry/itestseries_repo.dart';
import 'package:exam_prep_tool/app/data/modal/Ept_Chalanges/previous_test_modal.dart';
import 'package:exam_prep_tool/app/data/repositry/testseries_repo.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PreviousTestPageController extends GetxController {
  // List of items
  final List<String> items = ['Apple', 'Banana', 'Orange', 'Grapes'];

  // Selected value (reactive)
  RxString? selectedValue = RxString('');
  String formatDateTime(String dateTimeString) {
    final parsedDate = DateTime.parse(dateTimeString);
    return DateFormat("dd-MM-yyyy hh:mm a").format(parsedDate);
  }

  final attemptedTests = <PreviousTest>[].obs;
  final notAttemptedTests = <PreviousTest>[].obs;

  final TestSeriesRepo repositry = TestSeriesRepoIMPL();
  var isLoading = false.obs;
  final PrefUtils prefutils = Get.find();

  final previostest = <PreviousTest>[].obs;
  var filteredTests = <PreviousTest>[].obs; // search filtered list
  var searchText = ''.obs;

  void onInit() {
    super.onInit();
    getPrevioustestDetail();

    // jab bhi previostest badle, filteredTests bhi update ho
    ever(previostest, (_) => applyFilter());

    // jab bhi search text badle, apply filter
    ever(searchText, (_) => applyFilter());
  }

  void applyFilter() {
    final query = searchText.value.trim().toLowerCase();

    if (query.isEmpty) {
      filteredTests.assignAll(previostest);
    } else {
      filteredTests.assignAll(previostest.where((test) {
        final name = test.testName?.toLowerCase() ?? '';
        return name.contains(query);
      }).toList());
    }
  }

  void getPrevioustestDetail() async {
    try {
      isLoading(true);

      final response = await repositry.getPreviousTest(
          'Bearer ${prefutils.getToken().toString()}',
          testType,
          prefutils.getID().toString(),
          "");

      if (response.data != null) {
        final dataList = response.data?.data ?? [];

        // ✅ assign data to main list
        previostest.assignAll(dataList);

        // ✅ also update filtered list so UI can show immediately
        filteredTests.assignAll(dataList);

        // sort/filter to make attempted first
        previostest.sort((a, b) {
          final aAttempted = a.attempted?.toLowerCase() == "yes" ? 0 : 1;
          final bAttempted = b.attempted?.toLowerCase() == "yes" ? 0 : 1;
          return aAttempted.compareTo(bAttempted);
        });

        // ✅ reapply search if user had already typed something
        applyFilter();
      } else {
        print('❌ Failed to fetch data');
      }
    } catch (e) {
      print('⚠️ Error fetching data: $e');
    } finally {
      isLoading(false);
    }
  }
}
