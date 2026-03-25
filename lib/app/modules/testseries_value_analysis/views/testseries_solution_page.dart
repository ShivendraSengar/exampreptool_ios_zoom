import 'package:exam_prep_tool/app/data/modal/test_series/view_answerdetail_page_modal.dart';
import 'package:exam_prep_tool/app/modules/testseries_value_analysis/controllers/testseries_view_analysis_controller.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:velocity_x/velocity_x.dart';

class TestSeriesSolution extends GetView<TestseriesViewAnlysisController> {
  const TestSeriesSolution({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
        color: Vx.white,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          var screenWidth = MediaQuery.of(context).size.width;
          bool isSmallScreen = screenWidth < 800;

          return SingleChildScrollView(
            child: Column(
              children: List.generate(controller.viewAnslist.length, (index) {
                var answerItem = controller.viewAnslist[index];

                if (answerItem.testId != null &&
                    answerItem.testId!.questions != null) {
                  return Column(
                    children: List.generate(
                        answerItem.testId!.questions!.length, (questionIndex) {
                      var question =
                          answerItem.testId!.questions![questionIndex];
                      var userAnswer = answerItem.answers?.firstWhere(
                        (a) => a.question == question.id,
                        orElse: () => Answer(answer: '', isRight: false),
                      );

                      return Padding(
                        padding: const EdgeInsets.all(0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildQuestionHeader(
                                question, questionIndex, isSmallScreen),

                            // Options and user answer
                            ListTile(
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Options:",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing:
                                        8.0, // Horizontal spacing between items
                                    runSpacing:
                                        8.0, // Vertical spacing when wrapped
                                    children: List.generate(
                                      question.options!.length,
                                      (optionIndex) {
                                        var option = question
                                            .options![optionIndex].option;
                                        bool isCorrectAnswerInExplanation =
                                            question.explanation!.text!
                                                .contains(option!);

                                        return Container(
                                          decoration: BoxDecoration(
                                            color: isCorrectAnswerInExplanation
                                                ? Colors.green
                                                : Colors.grey.shade200,
                                            borderRadius:
                                                BorderRadius.circular(5.0),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6.0, horizontal: 10.0),
                                          child: Html(
                                            data: option,
                                            style: {
                                              "body": Style(
                                                  fontSize: FontSize(16.0),
                                                  fontWeight: FontWeight.bold),
                                              "p": Style(
                                                  margin:
                                                      Margins.only(bottom: 10)),
                                            },
// )
//                                            Text(
//                                             option,
//                                             style: TextStyle(
//                                               color:
//                                                   isCorrectAnswerInExplanation
//                                                       ? Colors.white
//                                                       : Colors.black,
//                                             ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment
                                    .start, // Align text to the start
                                children: [
                                  if (question.type == "msq") ...[
                                    const Text(
                                      "You haven't attempted this question",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Container(
                                        padding: const EdgeInsets.all(
                                            8.0), // Add some padding for better presentation
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5)),
                                          color: Colors.red,
                                        ),
                                        child: Html(
                                          data: userAnswer?.answer != null
                                              ? userAnswer!.answer
                                              : "<p>No Answer</p>",
                                          style: {
                                            "body": Style(
                                              fontSize: FontSize(16.0),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          },
                                        )),
                                  ] else if (question.type == "mcq") ...[
                                    const Text(
                                      "You haven't attempted this question",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Container(
                                        padding: const EdgeInsets.all(
                                            3.0), // Add some padding for better presentation
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5)),
                                          // color: Colors.red,
                                        ),
                                        child: Html(
                                          data: userAnswer?.answer != null
                                              ? userAnswer!.answer
                                              : "<p>No Answer</p>",
                                          style: {
                                            "body": Style(
                                              fontSize: FontSize(16.0),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          },
                                        )

                                        // Text(
                                        //   " ${userAnswer!.answer.toString()}",
                                        //   style: const TextStyle(
                                        //       color: Colors.white),
                                        // ),
                                        )
                                  ] else if (question.type == "integer") ...[
                                    Row(
                                      children: [
                                        const Text(
                                          "Attempted Answer:",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.all(
                                              8.0), // Add some padding for better presentation
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(5)),
                                            // color: Colors.red,
                                          ),
                                          child: Text(
                                            userAnswer!.answer.toString(),
                                            style: const TextStyle(
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  ] else ...[
                                    const Text(
                                      "Attempted Answer:",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      userAnswer!.answer.toString(),
                                      style:
                                          const TextStyle(color: Colors.black),
                                    ),
                                  ],
                                ],
                              ),
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // ✅ "Ans:" label in its own row
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 12),
                                  color: const Color.fromARGB(255, 3, 151, 55),
                                  child: const Text(
                                    "Ans:",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),

                                // ✅ Explanation text rendered in HTML
                                Html(
                                  data: """
               <pre><code>${correctHtmlContent(question.explanation?.text ?? 'N/A')}</code></pre>
                 """,
                                  style: {
                                    "body": Style(
                                      fontWeight: FontWeight.bold,
                                      fontSize: FontSize(16.0),
                                    ),
                                    "pre": Style(fontFamily: 'monospace'),
                                    "code": Style(
                                      backgroundColor: Colors.grey.shade100,
                                    ),
                                  },
                                ).w(650),

                                const SizedBox(height: 10),

                                // ✅ Image display (optional)
                                if (question.explanation?.image != null &&
                                    question.explanation!.image!.isNotEmpty)
                                  Image.network(
                                    imageUrl +
                                        question.explanation!.image.toString(),
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Text('');
                                    },
                                  ),
                              ],
                            ).p(5)
                          ],
                        ),
                      );
                    }),
                  );
                } else {
                  return const Text('No questions available');
                }
              }),
            ),
          );
        }));
  }

  String truncateHtml(String html, int startIndex, int endIndex) {
    // Strip HTML tags
    RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: false);
    String plainText = html.replaceAll(exp, '');

    // Truncate plain text
    if (plainText.length > endIndex) {
      return plainText.substring(startIndex, endIndex) + '...';
    } else {
      return plainText;
    }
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

  Widget buildQuestionHeader(question, int questionIndex, isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Question : ${questionIndex + 1}",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                "${question.type}"
                    .toUpperCase()
                    .text
                    .semiBold
                    .color(Vx.white)
                    .make()
                    .p(5)
                    .box
                    .roundedSM
                    .color(const Color.fromARGB(255, 233, 233, 10))
                    .make(),
                5.widthBox,
                " + ${question.marks}"
                    .toUpperCase()
                    .text
                    .semiBold
                    .color(Vx.white)
                    .make()
                    .p(5)
                    .box
                    .roundedSM
                    .color(Vx.green700)
                    .make(),
                5.widthBox,
                " - ${question.negativeMarks}"
                    .toUpperCase()
                    .text
                    .semiBold
                    .color(Vx.white)
                    .make()
                    .p(5)
                    .box
                    .roundedSM
                    .color(Vx.red700)
                    .make(),
                5.widthBox,
              ],
            ),
          ],
        ),
        isSmallScreen
            ? Html(
                data: """
                <pre><code>${correctHtmlContent(question.question.toString())}</code></pre>
              """,
                style: {
                  "body": Style(
                      fontWeight: FontWeight.bold, fontSize: FontSize(16.0)),
                  "pre": Style(fontFamily: 'monospace'),
                  "code": Style(backgroundColor: Colors.grey.shade100),
                },
              ).w(350)
            : Html(
                data: """
                <pre><code>${correctHtmlContent(question.question.toString())}</code></pre>
              """,
                style: {
                  "body": Style(
                      fontWeight: FontWeight.bold, fontSize: FontSize(16.0)),
                  "pre": Style(fontFamily: 'monospace'),
                  "code": Style(backgroundColor: Colors.grey.shade100),
                },
              ).w(650),
        if (question.explanation?.image != null &&
            question.explanation!.image!.isNotEmpty)
          Image.network(
            imageUrl + question.explanation!.image.toString(),
            errorBuilder: (context, error, stackTrace) {
              return const Text('');
            },
          )
        else
          const Text(''),
      ],
    );
  }
}
