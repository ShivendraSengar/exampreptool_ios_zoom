import 'package:exam_prep_tool/app/modules/network_page/controllers/network_page_controller.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_textfield.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    final networkController = Get.find<NetworkPageController>();
    return Container(
        // height: double.infinity,
        // width: double.infinity,
        decoration: const BoxDecoration(color: Colors.white),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
              child: Column(children: [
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
                height: 800,
                transform: Matrix4.translationValues(0, -40, 0),
                padding:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // 🔴 Network status banner
                    // Obx(() {
                    //   return networkController.isConnected.value
                    //       ? const SizedBox.shrink()
                    //       : Container(
                    //           color: Colors.red,
                    //           width: double.infinity,
                    //           padding: const EdgeInsets.all(8),
                    //           child: const Text(
                    //             'No Internet Connection',
                    //             style: TextStyle(color: Colors.white),
                    //             textAlign: TextAlign.center,
                    //           ),
                    //         );
                    // }),
                    // Image.asset(
                    //   Assets.images.loginHeaderBg.path,
                    //   height: 90,
                    //   fit: BoxFit.fill,
                    //   width: double.infinity,
                    // ),
                    // 50.heightBox,
                    "Login"
                        .text
                        .size(35)
                        // .textStyle(AppStyle.txtPoppinsMedium14Gray90002)
                        .fontWeight(FontWeight.w700)
                        .fontFamily(
                          'Poppins',
                        )
                        .make()
                        .paddingSymmetric(horizontal: 25, vertical: 05),
                    5.heightBox,
                    "Please Signin to Continue"
                        .text
                        .textStyle(AppStyle.txtPoppinsMedium14Gray90002)
                        .color(textcolor)
                        .make()
                        .paddingSymmetric(horizontal: 25, vertical: 5),
                    40.heightBox,
                    Container(
                      alignment: Alignment.center,
                      height: 65,
                      child: MyCustomTextField(
                        controller: controller.mobileController,

                        //labelText: 'Enter your E -mail',
                        hintText: 'Enter Mobile Number',
                        prefixIcon: Icons.phone,
                        suffixIcon: Icons.visibility,
                        onChanged: (value) {
                          // Handle the text input changes
                          print('Input changed: $value');
                        },
                      ).paddingSymmetric(horizontal: 15),
                    ),
                    20.heightBox,
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        alignment: Alignment.center,
                        height: 45,
                        // width: 300,
                        decoration: BoxDecoration(
                            gradient: horizontalGradient,
                            borderRadius: BorderRadius.circular(25)),
                        child: Text(
                          "Login".toUpperCase(),
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white),
                        ),
                      ).onTap(() {
                        controller.mobilelogin();

                        // emailtext == controller.email.text;
                        // controller.login();
                        // showOtpDialog(context);
                        // Get.toNamed(Routes.OTP_SCREEN);
                      }).paddingSymmetric(horizontal: 15),
                    ),
                    20.heightBox,

                    buildRow(),
                    20.heightBox,
                    Container(
                      alignment: Alignment.center,
                      height: 65,
                      child: MyCustomTextField(
                        controller: controller.email,

                        //labelText: 'Enter your E -mail',
                        hintText: 'Enter your E -mail',
                        prefixIcon: Icons.email,
                        suffixIcon: Icons.visibility,
                        onChanged: (value) {
                          // Handle the text input changes
                          print('Input changed: $value');
                        },
                      ).paddingSymmetric(horizontal: 15),
                    ),
                    20.heightBox,
                    buildTextField(
                        controller.password, controller.isPasswordVisible),
                    25.heightBox,
                    Container(
                            alignment: Alignment.centerRight,
                            child: buildButton())
                        .paddingSymmetric(horizontal: 25),
                    const SizedBox(
                      height: 30,
                    ),

                    buildRow(),
                    20.heightBox,
                    InkWell(
                      onTap: () {
                        controller.googleLogin();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade400),
                          color: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'images/google.png',
                              height: 25,
                              width: 30,
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "Continue with Google",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ).paddingSymmetric(horizontal: 15),
                    ),
                    Container(
                        height: 50,
                        alignment: Alignment.bottomCenter,
                        child: buidSignUp()),
                    // 20.heightBox,
                  ],
                )),
          ])),
        ));
  }

  buidSignUp() {
    return GestureDetector(
        onTap: () {
          prefutils.clearPreferencesData();
          Get.toNamed(Routes.MOBILE_SIGNUP_PAGE);

          // Get.toNamed(Routes.SIGNUP_SCREEN);
          controller.email.clear();
          controller.password.clear();
          print('Text tapped!');
        },
        child: RichText(
          text: TextSpan(
            children: <TextSpan>[
              TextSpan(
                text: "Don't have an account ?",
                style: TextStyle(fontWeight: FontWeight.bold, color: textcolor),
              ),
              TextSpan(
                text: 'SIGN UP',
                style: TextStyle(fontWeight: FontWeight.bold, color: textcolor),
              ),
            ],
          ),
        ));
  }

  Widget buildTextField(
      TextEditingController controller, RxBool isPasswordVisible) {
    return Card(
      color: textfield,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(30),
        ),
      ),
      elevation: 3.0,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            5.widthBox,
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.lock, color: Colors.grey),
            ),
            Expanded(
              child: Obx(
                () => TextField(
                  obscureText:
                      !isPasswordVisible.value, // Password visibility toggle
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: "Enter Your Password",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            // Password visibility toggle button
            Obx(
              () => IconButton(
                icon: Icon(
                  isPasswordVisible.value
                      ? Icons.visibility // Hide icon
                      : Icons.visibility_off, // Show icon
                  color: Colors.grey,
                ),
                onPressed: () {
                  // Toggle password visibility
                  isPasswordVisible.value = !isPasswordVisible.value;
                },
              ),
            ),

            InkWell(
              onTap: () {
                Get.toNamed(Routes.FORGETPASS_SCREEN);
              },
              child: const Padding(
                padding: EdgeInsets.only(right: 15),
                child: Text(
                  'Forget?',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color.fromARGB(255, 2, 32, 85),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).paddingSymmetric(horizontal: 15);
  }

//
  buildButton() {
    return Container(
      alignment: Alignment.center,
      height: 45,
      width: 125,
      decoration: BoxDecoration(
          gradient: horizontalGradient,
          borderRadius: BorderRadius.circular(25)),
      child: Text(
        "Log in".toUpperCase(),
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
      ),
    ).onTap(() {
      emailtext == controller.email.text;
      controller.login();
      //Get.toNamed(Routes.SELECTED_VIDIOLECTURE);
    });
  }

  buildRow() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            thickness: 2,
            color: Colors.grey.shade400,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "OR",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            thickness: 2,
            color: Colors.grey.shade400,
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 15);
  }
}
