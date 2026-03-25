import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/knowaboutept_page_controller.dart';

class KnowabouteptPageView extends GetView<KnowabouteptPageController> {
  const KnowabouteptPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KnowabuotepyPageView'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------- TOP BLUE GRADIENT ----------------
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: newhorizontalGradient,
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Welcome to The",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "ExamPrepTool",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // ---------------- WHITE CARD SECTION ----------------
            Container(
              width: double.infinity,
              height: Get.height,
              transform: Matrix4.translationValues(0, -40, 0),
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Join ExamPrepTool",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text.rich(
                    TextSpan(
                      text: "Already Have An Account? ",
                      style: TextStyle(fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Log In",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 35),
                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      "From Where You Hear About EPT",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Obx(() => Container(
                        padding: EdgeInsets.all(16),
                        width: double.infinity,
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            hint: const Text('Select Analysis Type'),
                            items: controller.selectedValues
                                .map((item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ))
                                .toList(),
                            value: controller.selectedItem.value.isEmpty
                                ? null
                                : controller.selectedItem.value,
                            onChanged: (val) {
                              controller.selectedItem.value = val ?? '';
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 45,
                              width: 250,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                                border: Border.all(width: 1, color: Vx.gray400),
                              ),
                            ),
                            iconStyleData: const IconStyleData(
                              icon: Icon(Icons.arrow_drop_down),
                              iconSize: 24,
                            ),
                            dropdownStyleData: const DropdownStyleData(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              offset: Offset(2, -7),
                            ),
                          ),
                        ),
                      )),
                  // const SizedBox(height: 10),
                  Obx(() => Container(
                        padding: EdgeInsets.all(16),
                        width: double.infinity,
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            hint: const Text('Preferred Course?'),
                            items: controller.interestedCourses
                                .map((item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ))
                                .toList(),
                            value: controller.selectedItem1.value.isEmpty
                                ? null
                                : controller.selectedItem1.value,
                            onChanged: (val) {
                              controller.selectedItem1.value = val ?? '';
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 45,
                              width: 250,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                                border: Border.all(width: 1, color: Vx.gray400),
                              ),
                            ),
                            iconStyleData: const IconStyleData(
                              icon: Icon(Icons.arrow_drop_down),
                              iconSize: 24,
                            ),
                            dropdownStyleData: const DropdownStyleData(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              offset: Offset(2, -7),
                            ),
                          ),
                        ),
                      )),
                  20.heightBox,
                  ElevatedButton(
                    onPressed: () {
                      print(
                          "AAAAAAA   ${controller.selectedItem.value}${controller.selectedItem1.value}");
                      Get.toNamed(
                        Routes.EMAIL_SIGNUP_PAGE,
                        arguments: {
                          'source': controller.selectedItem.value,
                          'intrestedCourse': controller.selectedItem1.value,
                        },
                      );
                      Get.toNamed(Routes.EMAIL_SIGNUP_PAGE);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B55D9),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 110, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Continue",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
