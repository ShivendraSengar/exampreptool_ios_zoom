import 'package:exam_prep_tool/app/modules/network_page/controllers/network_page_controller.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:get/get.dart';

Future<bool> checkBeforeApiCall() async {
  final networkCtrl = Get.find<NetworkPageController>();

  if (!networkCtrl.isConnected.value) {
    showToastMessage("No Internet", "Please check your connection.");
    return false;
  }
  return true;
}
