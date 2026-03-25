import 'dart:async';
import 'dart:developer';

import 'package:exam_prep_tool/app/data/irepositry/itestseries_repo.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/weekley_testSeries_modal.dart';
import 'package:exam_prep_tool/app/data/params/submit_testseries_Ans_params.dart';
import 'package:exam_prep_tool/app/data/repositry/testseries_repo.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TestseriesMcqController extends GetxController {
  final TestSeriesRepo repositry1 = TestSeriesRepoIMPL();
  final TestsearisController testcontroller = Get.find();

  RxBool isVisible = false.obs;
  // For Integer answers
// For Integer input field
  var savedAnswers =
      <String, int>{}; // Question ID -> Selected Option Index (for MCQ)
  var savedMsqAnswers = <String,
      List<int>>{}; // Question ID -> List of Selected Option Indexes (for MSQ)
  var savedIntegerAnswers = <String, double>{};
  // Initialize with saved value if exists
  void loadSavedAnswer(String questionId) {
    if (integerAnswer.value != null) {
      inputAnswer.value.text = integerAnswer.value.toString();
    } else if (savedIntegerAnswers.containsKey(questionId)) {
      integerAnswer.value = savedIntegerAnswers[questionId];
      inputAnswer.value.text = integerAnswer.value.toString();
    }
  }

  RxBool isLoading = false.obs;
  Rx<TextEditingController> inputAnswer = TextEditingController().obs;
  Rx<Duration> duration = Duration().obs;
  Timer? timer;
  RxString startTimeFormatted = ''.obs;
  RxString endTimeFormatted = ''.obs;
  RxDouble usedTime = 1.0.obs;
  var answerlist = [].obs;
  RxList<int> markedForReviewQuestions = <int>[].obs;
  RxList<int> answeredQuestions = <int>[].obs;
  RxList<int> notvisited = <int>[].obs;

  // var answeredQuestions = <int>[].obs;
  // var markedForReviewQuestions = <int>[].obs;
  // var notvisited = <int>[].obs;
  var currentQuestionIndex = 0.obs;
  final testSeries = Testseries().obs; // Rx<Testseries>
  final arguments = Get.arguments;
  var selectedOptionIndex = (-1).obs;
  var selectedOptionIndexes = RxList<int>(); //
  var integerAnswer = Rx<double?>(null); // For storing integer type answers

  var reviewMarks = 0.obs;
  // RxDouble incorrectMarks = 0.0.obs;
  RxDouble submitanswermarks = 0.0.obs;
  var attempted = 0.obs;
  // AnswerList
  final answersList = <Map<String, dynamic>>[].obs;

  RxDouble totalMarks = 0.0.obs;
  RxDouble incorrectMarks = 0.0.obs;
  var finalMarks = 0.0.obs;
// Save Marks
  // Save marks for the specific test ID

  var marksMap = <String, double>{}.obs;

  // Function to calculate and save final marks
  void calculateFinalMarks(String testId) {
    finalMarks.value = totalMarks.value - incorrectMarks.value;

    // Save the final marks for the specific test ID
    marksMap[testId] = finalMarks.value;

    print("Final Marks for Test ID $testId: ${finalMarks.value}");
  }

// timer define duration
  void startTimer(int minutes, Function onTimeUp) {
    DateTime startTime = DateTime.now();
    DateTime endTime = startTime.add(Duration(minutes: minutes));

    // Calculate used time in minutes
    double usedTime = calculateUsedTime(startTime, endTime);

    print("Used Time: $usedTime minutes");

    // Format the start and end times
    startTimeFormatted.value =
        DateFormat('EEE MMM d yyyy HH:mm:ss \'GMT\'Z').format(startTime);
    endTimeFormatted.value =
        DateFormat('EEE MMM d yyyy HH:mm:ss \'GMT\'Z').format(endTime);

    duration.value = Duration(minutes: minutes);
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (duration.value.inSeconds > 0) {
        duration.value = duration.value - Duration(seconds: 1);
      } else {
        timer.cancel();
        onTimeUp();
      }
    });
  }

  void stopTimer() {
    if (timer != null) {
      timer?.cancel();
      timer = null;
    }
  }

  // Calculate used time in minutes
  double calculateUsedTime(DateTime startTime, DateTime endTime) {
    Duration usedDuration = endTime.difference(startTime);
    double usedTime = usedDuration.inSeconds / 60.0;
    return usedTime;
  }

  @override
  void onInit() {
    super.onInit();
    if (integerAnswer.value != null) {
      inputAnswer.value.text = integerAnswer.value.toString();
    }
  }

  testAnswerquestion() {
    try {
      isLoading.value = false;
      List<Answer> answers =
          answersList.map((item) => Answer.fromJson(item)).toList().obs;
      final param = SubmitAnswerparams()
        ..marksGot = 0
        ..userId = prefUtils.getID().toString()
        ..testId = testSeries.value.id
        ..startTime = startTimeFormatted.value
        ..submit = 'null'
        ..endTime = endTimeFormatted.value
        ..usedTime = usedTime.value
        ..answers = answers;
      var response = repositry1.testSeriesAnswer(
          'Bearer ${prefUtils.getToken().toString()}', param);

      if (response != null) {
        Get.offAll(Routes.HOME);
      }
      isLoading.value = false;
    } catch (e) {
      log(e.toString());
    }
  }

  // ///////////////////////////// submit test Api

  submitAnswerquestion() {
    try {
      isLoading.value = false;
      List<Answer> answers =
          answersList.map((item) => Answer.fromJson(item)).toList().obs;
      final param = SubmitAnswerparams()
        ..marksGot = 0
        ..userId = prefUtils.getID().toString()
        ..testId = testSeries.value.id
        ..startTime = startTimeFormatted.value
        ..submit = 'yes'
        ..endTime = endTimeFormatted.value
        ..usedTime = usedTime.value
        ..answers = answers;
      var response = repositry1.testSeriesAnswer(
          'Bearer ${prefUtils.getToken().toString()}', param);

      if (response != null) {
        Get.offAll(Routes.HOME);
      }
      isLoading.value = false;
    } catch (e) {
      log(e.toString());
    }
  }

  // Add these getters
  int get attemptedCount => answeredQuestions.length;
  int get notAttemptedCount =>
      (testSeries.value.questions?.length ?? 0) - attemptedCount;

  int get reviewCount => markedForReviewQuestions.length;

  @override
  void onClose() {
    timer?.cancel();
    inputAnswer.value.dispose();
    super.onClose();
  }

  void selectOption(int index, Function onTimeUp) {
    selectedOptionIndex.value = index;
  }

  void submitAnswer() {
    final index = currentQuestionIndex.value;

    // Check if any answer was given
    final hasAnswer = selectedOptionIndex.value != -1 ||
        selectedOptionIndexes.isNotEmpty ||
        integerAnswer.value != null;

    if (hasAnswer) {
      // ✅ Mark as answered
      if (!answeredQuestions.contains(index)) {
        answeredQuestions.add(index);
      }

      // ✅ Remove from review if necessary
      if (markedForReviewQuestions.contains(index)) {
        markedForReviewQuestions.remove(index);
        if (reviewMarks > 0) reviewMarks--;
      }
    } else {
      // ❌ If not answered, make sure it's marked as not visited
      answeredQuestions.remove(index);
      if (!notvisited.contains(index)) {
        notvisited.add(index);
      }
    }

    // ✅ Clear current selection
    selectedOptionIndex.value = -1;
    selectedOptionIndexes.clear();
    integerAnswer.value = null;

    // // ✅ Always go to next question (if available)
    // if (index < testSeries.value.questions!.length - 1) {
    //   currentQuestionIndex.value++;
    // } else {
    //   print("✅ Last question reached. You can now submit the quiz.");
    //   // Optionally call: onTimeUp();
    // }
  }

  void previousQuestion() {
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--;
      selectedOptionIndex.value = -1; // Reset selected option
    }
  }

  void clearAnswerAndUnmark() {
    print("clearAnswerAndUnmark called");

    int index = currentQuestionIndex.value;
    var questionId = testSeries.value.questions![index].id;

    // Clear all answer types
    selectedOptionIndex.value = -1;
    selectedOptionIndexes.clear();
    integerAnswer.value = null;

    savedAnswers.remove(questionId);
    savedMsqAnswers.remove(questionId);
    savedIntegerAnswers.remove(questionId);

    // ✅ Remove from answered, review, notvisited
    answeredQuestions.remove(index);
    markedForReviewQuestions.remove(index);
    notvisited.remove(index); // optional: you might want to keep if needed

    if (reviewMarks > 0) reviewMarks--;

    print("✅ Question $index reset to default (white color expected)");
  }

  void updateCurrentQuestionIndex(int index) {
    currentQuestionIndex.value = index;

    // Mark as visited
    if (notvisited.contains(index)) {
      notvisited.remove(index);
    }
  }

  final ScrollController questionScrollController = ScrollController();
  int currentRowStartIndex = 0;

  void updateCurrentQuestionIndext(int index) {
    currentQuestionIndex.value = index;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!questionScrollController.hasClients) return;

      const itemWidth = 56.0;
      const visibleItemCount = 6;

      // 👇 Always align selected question to rightmost of window
      currentRowStartIndex = (index - visibleItemCount + 1).clamp(0, index);

      final targetOffset = currentRowStartIndex * itemWidth;
      final maxScroll = questionScrollController.position.maxScrollExtent;
      final safeOffset = targetOffset.clamp(0.0, maxScroll);

      questionScrollController.animateTo(
        safeOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void scrollToCurrentIndex() {
    double scrollOffset = currentQuestionIndex.value * 56.0;
    questionScrollController.animateTo(
      scrollOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void markForReview() {
    // Total number of questions
    final totalQuestions = testSeries.value.questions!.length;

    // Check if the current question index is within the valid range
    if (currentQuestionIndex.value < totalQuestions) {
      // Add the current question to the marked for review list if not already added
      if (!markedForReviewQuestions.contains(currentQuestionIndex.value)) {
        markedForReviewQuestions.add(currentQuestionIndex.value);
        reviewMarks++;
        answeredQuestions
            .add(currentQuestionIndex.value); // Increment review marks
      }

      // Reset selected option index
      selectedOptionIndex.value = -1;

      // Move to next question
      if (currentQuestionIndex.value < totalQuestions - 1) {
        currentQuestionIndex.value++;
      } else {
        print("Quiz is finished, no more questions to review.");
      }
    } else {
      print("Index out of range: All questions have been reviewed.");
    }
  }

/////////////////////////////////////////////////////////////////////
  ///
}
