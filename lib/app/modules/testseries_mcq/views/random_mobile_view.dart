import 'package:exam_prep_tool/app/data/modal/test_series/weekley_testSeries_modal.dart';
import 'package:exam_prep_tool/app/modules/test_series_home/controllers/testsearis_controller.dart';
import 'package:exam_prep_tool/app/modules/testseries_mcq/controllers/testseries_mcq_controller.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';

class RandomMobileView extends GetView<TestseriesMcqController> {
  const RandomMobileView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final Testseries testSeries = Get.arguments as Testseries;

    controller.testSeries.value = testSeries;
    void submitTest() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: Container(
              height: Get.height / 4,
              width: 400,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    "Your Test has been submitted"
                        .text
                        .size(20)
                        .fontWeight(FontWeight.bold)
                        .bold
                        .make(),
                    10.heightBox,
                    "You got ${(controller.totalMarks.value - controller.incorrectMarks.toDouble()).toStringAsFixed(2)} marks"
                        .text
                        .purple500
                        .size(16)
                        .bold
                        .make()
                        .p16(),
                  ],
                ),
              ),
            ),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // First, dismiss the dialog
                      Navigator.of(context).pop();
                      controller.testcontroller.startTest();
                      (); // End test and show solution

                      controller.submitAnswerquestion();
                      onSomeEvent();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text('OK'),
                  ).p16(),
                ],
              ),
            ],
          );
        },
      );
    } // // Define the onTimeUp function

    void onTimeUp() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            //title: Text('Time is up!${testSeries.questions!.length}'),
            content: Container(
              height: Get.height / 2.1,
              width: 400,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Obx(() {
                      final duration = controller.duration.value;
                      final hours = duration.inHours.toString().padLeft(2, '0');
                      final minutes =
                          (duration.inMinutes % 60).toString().padLeft(2, '0');
                      final seconds =
                          (duration.inSeconds % 60).toString().padLeft(2, '0');
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Table(
                            border: TableBorder.all(),
                            children: [
                              TableRow(children: [
                                "Time Remain".text.make().p8(),
                                "$hours:$minutes:$seconds".text.make().p8(),
                              ]),
                              TableRow(children: [
                                "Total Questions".text.make().p8(),
                                testSeries.questions!.length.text.make().p8(),
                              ]),
                              TableRow(children: [
                                "Mark For Review".text.make().p8(),
                                controller.markedForReviewQuestions.length.text
                                    .make()
                                    .p8(),
                              ]),
                              TableRow(children: [
                                "Attempted".text.make().p8(),
                                controller.attemptedCount
                                    .toString()
                                    .text
                                    .make()
                                    .p8(),
                              ]),
                              TableRow(children: [
                                "Not Attempted".text.make().p8(),
                                controller.notAttemptedCount.text.make().p8(),
                              ]),
                            ],
                          ).p16(),
                          //                          10.heightBox,
                          //                    "You got ${(controller.totalMarks.value - controller.incorrectMarks.toDouble()).toStringAsFixed(2)} marks"
                          // .text
                          // .purple500
                          // .size(16)
                          // .bold
                          // .make()
                          // .p16(),
                          // 8.heightBox,
                          "Are You Sure To Submit The Test !"
                              .text
                              .purple500
                              .size(18)
                              .bold
                              .make()
                              .p8(),
                          // 10.heightBox,
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      submitTest();
                      controller.submitAnswerquestion();
                      controller.stopTimer();

                      controller.testcontroller.startTest();

                      Navigator.of(context).pop();
// End test and show solution

                      onSomeEvent();
                    },
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child: const Text('YES'),
                  ).p16(),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text('NO'),
                  ).p16(),
                ],
              ),
            ],
          );
        },
      );
    }

// Start the timer with 1 hour for example
    controller.startTimer(testSeries.timeData!.duration!.toInt(), submitTest);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.timelapse_outlined,
              size: 40,
            ),
            30.widthBox,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Obx(() {
                  final duration = controller.duration.value;
                  final hours = duration.inHours.toString().padLeft(2, '0');
                  final minutes =
                      (duration.inMinutes % 60).toString().padLeft(2, '0');
                  final seconds =
                      (duration.inSeconds % 60).toString().padLeft(2, '0');
                  return Text("$hours:$minutes:$seconds");
                }),
                const SizedBox(height: 8),
                SizedBox(
                  width: 280,
                  height: 45,
                  child: Text(
                    controller.testSeries.value.testName?.toString() ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            )
          ],
        ),
        const SizedBox(height: 20),
        Padding(
            padding: const EdgeInsets.all(0.0),
            child: SizedBox(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() {
                      var currentQuestion =
                          controller.testSeries.value.questions?.length;
                      return Padding(
                          padding: const EdgeInsets.only(left: 8, right: 8),
                          child: Container(
                            child: Text(
                              ' ${controller.currentQuestionIndex.value + 1}',
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ));
                    }),
                    Obx(() {
                      return buildAnswerContainer(
                          controller.totalMarks.value, Colors.green);
                    }),
                    Obx(() {
                      return buildAnswerContainer(
                          controller.incorrectMarks.value, Colors.red);
                    }),
                    buildEndButton().onTap(() {
                      controller.testcontroller.startTest();
                      // End test and show solution

                      // Solution view logic
                      controller.stopTimer();
                      onTimeUp();
                      controller.submitAnswerquestion();
                      controller.testcontroller.dispose();
                      print("End Test");
                    }),
                  ],
                ),
                const SizedBox(height: 20),

                // Card(
                //   elevation: 1,
                //   child: Container(
                //     height: 60,
                //     width: double.infinity,
                //     padding: const EdgeInsets.all(3),
                //     child: ListView.builder(
                //       scrollDirection: Axis.horizontal,
                //       itemCount: testSeries.questions?.length ?? 0,
                //       itemBuilder: (context, index) {
                //         return Padding(
                //             padding: const EdgeInsets.all(8.0),
                //             child: Obx(() {
                //               // only color chnaged box
                //               Color cardColor;

                //               if (controller.markedForReviewQuestions
                //                   .contains(index)) {
                //                 cardColor = Colors.purple;
                //               } else if (controller.answeredQuestions
                //                   .contains(index)) {
                //                 cardColor = Colors.green;
                //               } else if (controller.notvisited
                //                   .contains(index)) {
                //                 cardColor = Colors.red;
                //               } else {
                //                 cardColor = Colors.white;
                //               }

                //               return Container(
                //                   width: 40,
                //                   height: 40,
                //                   alignment: Alignment.center,
                //                   decoration: BoxDecoration(
                //                       color: cardColor,
                //                       shape: BoxShape.circle,
                //                       border: Border.all(
                //                           width: 1, color: Colors.black26)),
                //                   child: Center(
                //                     child: Text(
                //                       '${index + 1}',
                //                       style: const TextStyle(fontSize: 24),
                //                     ),
                //                   )).onTap(() {
                //                 controller.updateCurrentQuestionIndex(index);
                //               });
                //             }));
                //       },
                //     ),
                //   ),
                // ),

                Card(
                  elevation: 1,
                  child: Container(
                    height: 60,
                    width: double.infinity,
                    padding: const EdgeInsets.all(3),
                    child: ListView.builder(
                      controller: controller
                          .questionScrollController, // ✅ ScrollController
                      scrollDirection: Axis.horizontal,
                      itemCount: testSeries.questions?.length ?? 0,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Obx(() {
                            Color cardColor;

                            if (controller.markedForReviewQuestions
                                .contains(index)) {
                              cardColor = Colors.purple;
                            } else if (controller.answeredQuestions
                                .contains(index)) {
                              cardColor = Colors.green;
                            } else if (controller.notvisited.contains(index)) {
                              cardColor = Colors.grey;
                            } else {
                              cardColor = Colors.white;
                            }

                            bool isCurrent =
                                controller.currentQuestionIndex.value == index;

                            return Container(
                              width: 40,
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: cardColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  width: 2,
                                  color: isCurrent
                                      ? Colors.green
                                      : Colors.black26, // ✅ Highlight
                                ),
                              ),
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(fontSize: 18),
                              ),
                            ).onTap(() {
                              controller.updateCurrentQuestionIndex(index);
                            });
                          }),
                        );
                      },
                    ),
                  ),
                ),

                // buildEndButton().onTap(() {
                //   controller.testcontroller.startTest();

                //   onTimeUp();
                //   controller.submitAnswerquestion();
                //   controller.testcontroller.dispose();
                // })
              ],
            ))),
      ],
    );
  }

  buildAnswerContainer(text, color) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      height: 45,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 1, color: color)),
      child: Text(text.toStringAsFixed(2)),
    );
  }

  Widget buildEndButton() {
    return Container(
      height: 45,
      alignment: Alignment.center,
      width: 70,
      decoration: BoxDecoration(
          color: HexColor("#D20000"), borderRadius: BorderRadius.circular(5)),
      child: "End Test"
          .text
          .size(10)
          .fontWeight(FontWeight.bold)
          .color(Vx.white)
          .uppercase
          .make(),
    );
  }

  void onSomeEvent() {
    String testId = controller.testSeries.value.id.toString();
    controller.calculateFinalMarks(testId);

    if (controller.marksMap.containsKey(testId)) {
      // Get.delete<TestsearisController>();
      Get.offAndToNamed(
        Routes.TESTSERIES_VALUE_ANALYSIS,
        arguments: [controller.marksMap[testId], testId],
      );
    } else {
      showToastMessage("Error", "Marks could not be calculated.");
    }
  }
}
