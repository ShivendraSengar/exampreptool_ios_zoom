import 'package:get/get.dart';

import '../controllers/account_referal_controller.dart';

class AccountReferalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountReferalController>(
      () => AccountReferalController(),
    );
  }
}
