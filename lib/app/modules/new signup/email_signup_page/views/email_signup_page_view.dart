import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/email_signup_page_controller.dart';

class EmailSignupPageView extends GetView<EmailSignupPageController> {
  const EmailSignupPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EmailSignupPageView'),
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
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Enter Your Email Id ",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(controller.source.toString()),
                  Text(controller.interestedCourse.toString()),
                  TextField(
                    controller: controller.nameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      hintText: "Enter Your name",
                      filled: true,
                      fillColor: const Color(0xFFF5F7FA),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Obx(
                    () => Text(controller.prefutils.getID().toString()),
                  ),
                  TextField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: "Enter Your Email ID",
                      filled: true,
                      fillColor: const Color(0xFFF5F7FA),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      print(
                          "prefutils.getreferralcode().toString()${controller.prefutils.getToken().toString()}");
                      controller.otpSendMail();

                      controller.emailVerify();
                      //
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
