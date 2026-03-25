import 'package:get/get.dart';

import '../controllers/email_signup_page_controller.dart';

class EmailSignupPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmailSignupPageController>(
      () => EmailSignupPageController(),
    );
  }
}
