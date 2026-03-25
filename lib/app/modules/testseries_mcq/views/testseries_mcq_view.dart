// ignore_for_file: unused_local_variable

import 'package:exam_prep_tool/app/data/modal/test_series/weekley_testSeries_modal.dart';
import 'package:exam_prep_tool/app/modules/testseries_mcq/views/random_mobile_view.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';
import '../controllers/testseries_mcq_controller.dart';

class TestseriesMcqView extends GetView<TestseriesMcqController> {
  const TestseriesMcqView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final Testseries testSeries = Get.arguments as Testseries;

    controller.testSeries.value = testSeries;

    return WillPopScope(
        onWillPop: () async {
          Get.offAll(Routes.TESTSEARIS); // 👈 your test series list route
          return false;
        },
        child: Scaffold(
          appBar: buildAppbar(),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
              child: Container(
                height: Get.height,
                child: SingleChildScrollView(
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const RandomMobileView(),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              const SizedBox(height: 8),
                              Obx(() {
                                var question =
                                    controller.testSeries.value.questions?[
                                        controller.currentQuestionIndex.value];
                                var currentQuestion = controller
                                    .testSeries.value.questions?.length;
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 8, right: 0),
                                      child: Text(
                                        'Question : ${controller.currentQuestionIndex.value + 1}',
                                        style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        child: Text(
                                          ' ${question!.type}',
                                          style: const TextStyle(
                                              color: Vx.white,
                                              fontWeight: FontWeight.bold),
                                        )
                                            .box
                                            .roundedSM
                                            .make()
                                            .paddingSymmetric(
                                                horizontal: 8, vertical: 4)
                                            .color(const Color.fromARGB(
                                                255, 29, 30, 29)),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                              5.heightBox,
                              Obx(() {
                                var question =
                                    controller.testSeries.value.questions?[
                                        controller.currentQuestionIndex.value];

                                // Load the previously selected answer if available
                                if (question != null) {
                                  controller.selectedOptionIndex.value =
                                      controller.savedAnswers[question.id] ??
                                          -1;
                                  controller.selectedOptionIndexes.value =
                                      controller.savedMsqAnswers[question.id] ??
                                          [];
                                  controller.inputAnswer.value.text = controller
                                          .savedIntegerAnswers[question.id]
                                          ?.toString() ??
                                      '';
                                }

                                return SizedBox(
                                  height: Get.height,
                                  width: 600,
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        if (question != null) ...[
                                          buildHtml(correctHtmlContent(
                                              question.question!)),

                                          if (question.questionImage != null &&
                                              question
                                                  .questionImage!.isNotEmpty)
                                            Image.network(
                                              imageUrl +
                                                  question.questionImage
                                                      .toString(),
                                              height: 90,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return const Text(
                                                    ''); // Placeholder text
                                              },
                                            )
                                          else
                                            const Text(
                                                ''), // Placeholder text when no image is available
                                          const SizedBox(height: 2),
                                          //////////////////Question Part                         // ///////////////////////////

                                          buildQuestionInputWidget(
                                              question, controller),
                                          5.heightBox,

                                          /////////////////////////////Mobileview code
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  controller
                                                      .clearAnswerAndUnmark();
                                                },
                                                child: buildButton("clear"),
                                              ),

                                              // Save and Next button

                                              Obx(() {
                                                final isLastQuestion = controller
                                                        .currentQuestionIndex
                                                        .value ==
                                                    testSeries
                                                            .questions!.length -
                                                        1;
                                                final question = testSeries
                                                        .questions![
                                                    controller
                                                        .currentQuestionIndex
                                                        .value];

                                                return InkWell(
                                                  onTap: () {
                                                    bool isAnswered = false;
                                                    String? selectedOption;
                                                    bool isCorrect = false;

                                                    // ✅ Handle MCQ
                                                    if (question.type ==
                                                        'mcq') {
                                                      final selectedOptionIndex =
                                                          controller
                                                              .selectedOptionIndex
                                                              .value;
                                                      if (selectedOptionIndex !=
                                                          -1) {
                                                        selectedOption = question
                                                            .options![
                                                                selectedOptionIndex]
                                                            .option;
                                                        isAnswered = true;
                                                        controller.savedAnswers[
                                                                question.id
                                                                    .toString()] =
                                                            selectedOptionIndex;
                                                      }

                                                      // ✅ Handle MSQ
                                                    } else if (question.type ==
                                                        'msq') {
                                                      if (controller
                                                          .selectedOptionIndexes
                                                          .isNotEmpty) {
                                                        selectedOption = controller
                                                            .selectedOptionIndexes
                                                            .map((index) =>
                                                                question
                                                                    .options![
                                                                        index]
                                                                    .option)
                                                            .join(', ');
                                                        isAnswered = true;
                                                        isCorrect = controller
                                                            .selectedOptionIndexes
                                                            .every(
                                                          (index) => question
                                                              .explanation!
                                                              .text!
                                                              .contains(question
                                                                  .options![
                                                                      index]
                                                                  .option!),
                                                        );
                                                        controller.savedMsqAnswers[
                                                                question.id
                                                                    .toString()] =
                                                            List<int>.from(
                                                                controller
                                                                    .selectedOptionIndexes);
                                                      }

                                                      // ✅ Handle Integer Type
                                                    } else if (question.type ==
                                                        'integer') {
                                                      if (controller
                                                              .integerAnswer
                                                              .value !=
                                                          null) {
                                                        selectedOption =
                                                            controller
                                                                .integerAnswer
                                                                .value
                                                                .toString();
                                                        isAnswered = true;
                                                        isCorrect = question
                                                                .explanation!
                                                                .text ==
                                                            selectedOption;
                                                        controller.savedIntegerAnswers[
                                                                question.id
                                                                    .toString()] =
                                                            controller
                                                                .integerAnswer
                                                                .value!;
                                                      }
                                                    }

                                                    // ✅ Common answer handling
                                                    if (isAnswered) {
                                                      if (question.type !=
                                                          'integer') {
                                                        isCorrect = question
                                                            .explanation!.text!
                                                            .contains(
                                                                selectedOption!);
                                                      }

                                                      final answerData = {
                                                        "answer":
                                                            selectedOption,
                                                        "question": question.id,
                                                        "isRight": isCorrect,
                                                      };

                                                      controller.answersList
                                                          .add(answerData);

                                                      if (isCorrect) {
                                                        controller.totalMarks
                                                                .value +=
                                                            question.marks!;
                                                      } else {
                                                        controller
                                                                .incorrectMarks
                                                                .value +=
                                                            question
                                                                .negativeMarks!
                                                                .toDouble();
                                                      }

                                                      // ✅ Unmark review if marked
                                                      int index = controller
                                                          .currentQuestionIndex
                                                          .value;
                                                      if (controller
                                                          .markedForReviewQuestions
                                                          .contains(index)) {
                                                        controller
                                                            .markedForReviewQuestions
                                                            .remove(index);
                                                        if (controller
                                                                .reviewMarks >
                                                            0)
                                                          controller
                                                              .reviewMarks--;
                                                      }

                                                      controller
                                                          .testAnswerquestion();
                                                      controller.submitAnswer();
                                                    } else {
                                                      // Even if unanswered, we may want to log or handle it
                                                      controller.submitAnswer();
                                                    }
                                                    controller
                                                        .scrollToCurrentIndex();
                                                    // ✅ Navigate to next question or finish
                                                    if (!isLastQuestion) {
                                                      controller
                                                          .currentQuestionIndex
                                                          .value++;
                                                    } else {
                                                      print(
                                                          "✅ Last question saved. Quiz finished.");
                                                      // Navigate to result page or show summary modal
                                                    }

                                                    print(
                                                        "📦 Answer List: ${controller.answersList}");
                                                  },
                                                  child: buildButton(
                                                      isLastQuestion
                                                          ? "Save & Finish"
                                                          : "Save and Next"),
                                                );
                                              }),

                                              //// Mark button code
                                              InkWell(
                                                onTap: () {
                                                  bool isAnswered = false;
                                                  String? selectedOption;
                                                  bool isCorrect = false;

                                                  if (question.type == 'mcq') {
                                                    final selectedOptionIndex =
                                                        controller
                                                            .selectedOptionIndex
                                                            .value;

                                                    if (selectedOptionIndex !=
                                                        -1) {
                                                      selectedOption = question
                                                          .options![
                                                              selectedOptionIndex]
                                                          .option;
                                                      isAnswered = true;
                                                    }
                                                  } else if (question.type ==
                                                      'msq') {
                                                    if (controller
                                                        .selectedOptionIndexes
                                                        .isNotEmpty) {
                                                      selectedOption = controller
                                                          .selectedOptionIndexes
                                                          .map((index) =>
                                                              question
                                                                  .options![
                                                                      index]
                                                                  .option)
                                                          .join(', ');
                                                      isAnswered = true;
                                                    }
                                                  } else if (question.type ==
                                                      'integer') {
                                                    if (controller.integerAnswer
                                                            .value !=
                                                        null) {
                                                      selectedOption =
                                                          controller
                                                              .integerAnswer
                                                              .value
                                                              .toString();
                                                      isAnswered = true;
                                                    }
                                                  }

                                                  if (isAnswered) {
                                                    isCorrect = question
                                                        .explanation!.text!
                                                        .contains(
                                                            selectedOption!);

                                                    final answerData = {
                                                      "answer": selectedOption,
                                                      "question": question.id,
                                                      "isRight": isCorrect,
                                                    };

                                                    controller.answersList
                                                        .add(answerData);

                                                    if (isCorrect) {
                                                      controller.totalMarks
                                                              .value +=
                                                          question.marks!;
                                                    } else {
                                                      controller.incorrectMarks
                                                              .value +=
                                                          question
                                                              .negativeMarks!
                                                              .toDouble();
                                                    }
                                                    controller
                                                        .scrollToCurrentIndex();
                                                    controller.markForReview();
                                                  } else {
                                                    Get.snackbar(
                                                        "Unanswered Question",
                                                        "Please select or enter an answer before marking for review.");
                                                  }
                                                },
                                                child: buildButton("Marked"),
                                              ),
                                            ],
                                          ).w(400)

                                          // : ////////////////////web view code
                                        ],
                                      ],
                                    ).w(Get.width / 2),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ));
  }

  Widget buildQuestionInputWidget(Question question, controller) {
    switch (question.type?.toLowerCase()) {
      case 'mcq':
        return Column(
          children: List.generate(question.options!.length, (index) {
            return RadioListTile(
              dense: true,
              visualDensity: const VisualDensity(vertical: -4),
              title: Html(
                data: question.options![index].option ?? '',
                style: {
                  "body": Style(
                    fontSize: FontSize(16.0),
                    fontWeight: FontWeight.bold,
                  ),
                },
              ),
              value: index,
              groupValue: controller.selectedOptionIndex.value,
              onChanged: (value) {
                final selected = value as int;
                if (controller.selectedOptionIndex.value == selected) {
                  controller.selectedOptionIndex.value = -1;
                  controller.savedAnswers.remove(question.id);
                } else {
                  controller.selectedOptionIndex.value = selected;
                  controller.savedAnswers[question.id.toString()] = selected;
                }
              },
            );
          }),
        );

      case 'msq':
        return Column(
          children: List.generate(question.options!.length, (index) {
            return CheckboxListTile(
              dense: true,
              visualDensity: const VisualDensity(vertical: -4),
              controlAffinity: ListTileControlAffinity.leading,
              title: Html(
                data: question.options![index].option ?? '',
                style: {
                  "body": Style(
                    fontSize: FontSize(16.0),
                    fontWeight: FontWeight.bold,
                  ),
                },
              ),
              value: controller.selectedOptionIndexes.contains(index),
              onChanged: (value) {
                if (value == true) {
                  controller.selectedOptionIndexes.add(index);
                } else {
                  controller.selectedOptionIndexes.remove(index);
                }
                controller.savedMsqAnswers[question.id.toString()] =
                    controller.selectedOptionIndexes.toList();
              },
            );
          }),
        );

      case 'integer':
        return TextField(
          controller: controller.inputAnswer.value,
          decoration: const InputDecoration(labelText: "Enter your answer"),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            final intValue = int.tryParse(value);
            if (intValue != null) {
              controller.integerAnswer.value = intValue.toDouble();
            } else {
              controller.integerAnswer.value = double.tryParse(value);
            }
            controller.savedIntegerAnswers[question.id.toString()] =
                controller.integerAnswer.value ?? 0.0;
          },
        );

      default:
        return const Text("Unsupported question type.");
    }
  }

  Widget buildHtml(String? htmlData) {
    return Html(
      data: htmlData ?? '',
      style: {
        "body": Style(
          fontSize: FontSize(16.0),
          fontWeight: FontWeight.bold,
          whiteSpace: WhiteSpace.normal,
        ),
        "pre": Style(
          whiteSpace: WhiteSpace.normal,
          fontFamily: 'monospace',
        ),
        "code": Style(
          fontFamily: 'monospace',
          whiteSpace: WhiteSpace.normal,
          backgroundColor: Colors.grey.shade100,
        ),
      },
    ).p(0).w(600);
  }

  buildButton(text) {
    return Container(
      alignment: Alignment.center,
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: BoxDecoration(
          color: HexColor("#BACDFF"), borderRadius: BorderRadius.circular(5)),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }

  buildAppbar() {
    return AppBar(
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Image.asset(
          //   Assets.images.headerLogo.path,
          //   height: 40,
          //   width: 110,
          //   fit: BoxFit.contain,
          // ),
          "Exam Prep Tool"
              .text
              .size(20)
              .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
              .color(Vx.white)
              .make(),
        ],
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(gradient: lineargrdient),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          Get.back();
        },
      ),
    );
  }

  String correctHtmlContent(String html) {
    return html
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('<pre>', '')
        .replaceAll('</pre>', '')
        .replaceAll('<stdio.h>', '&lt;stdio.h&gt;')
        .replaceAll('</stdio.h>', '');
  }
}
