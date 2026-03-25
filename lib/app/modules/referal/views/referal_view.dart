import 'package:exam_prep_tool/app/modules/privacy_policypage/views/privacy_policypage_view.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/referal_controller.dart';

class ReferalView extends GetView<ReferalController> {
  const ReferalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final referralCode = controller.prefutils.getreferralcode();
    final shareText =
        "Hey there! Ready to diinto the world of learning with EPT? 📚 Use my referral code and get offers on your subscription! Let's empower our learning journey together!\nMy referral code is: $referralCode";

    return Scaffold(
      appBar: buildAppbar(),
      body: Obx(() => controller.isLoading.value
          ? BuildShimmer(
              child: Column(
                children: [
                  buildSkeleton(),
                    buildSkeleton(),
                    buildSkeleton(),
                    buildSkeleton(),
                ],
              ),
            )
          : Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    elevation: 4,
                    color: Colors.white,
                    child: Column(
                      children: [
                        Image.asset(Assets.images.referalImage.path),
                        10.heightBox,
                        const Text("Refer And Get Exciting Offer Daily"),
                        20.heightBox,
                        Container(
                          alignment: Alignment.center,
                          width: 300,
                          height: 45,
                          decoration: BoxDecoration(
                            color: HexColor("f1f1F1"),
                            border: Border.all(
                                width: 2, color: HexColor("f3f3f3")),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 45,
                                  padding: const EdgeInsets.only(left: 8, top: 8),
                                  child: Text(
                                    referralCode!,
                                    style: const TextStyle(color: Colors.black),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              Container(
                                alignment: Alignment.center,
                                height: 45,
                                width: 120,
                                decoration: BoxDecoration(
                                    gradient: horizontalGradient,
                                    borderRadius: BorderRadius.circular(20)),
                                child: Text(
                                  controller.copied.value ? 'Copied' : 'Copy',
                                  style: const TextStyle(color: Colors.white),
                                ).box.make().paddingSymmetric(horizontal: 0),
                              ).onTap(() {
                                copyText(controller.profile.value.studentId?.referral ?? "");
                              }),
                            ],
                          ).box.roundedFull.make(),
                        ),
                        20.heightBox,

                        // // Invite Now Button
                        // Container(
                        //   width: 120,
                        //   height: 45,
                        //   alignment: Alignment.center,
                        //   decoration: BoxDecoration(
                        //       gradient: horizontalGradient,
                        //       borderRadius: BorderRadius.circular(29)),
                        //   child: const Text(
                        //     "Invite Now",
                        //     style: TextStyle(color: Colors.white),
                        //   ),
                        // ).onTap(() async {
                        //   await Share.share(shareText);
                        // }),

                        20.heightBox,

                        // Bottom Sheet for Sharing Options
                        ElevatedButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              builder: (context) => buildShareBottomSheet(
                                  context, shareText, referralCode!),
                            );
                          },
                          child: const Text('Share via'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )),
    );
  }

  // Build Bottom Sheet with Social Icons
  Widget buildShareBottomSheet(
      BuildContext context, String shareText, String referralCode) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 200,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Share this referral with your friends"),
          20.heightBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildShareOption(Assets.images.gmail.path, () {
                _shareViaEmail(shareText);
              }),
              buildShareOption(Assets.images.whatsapp.path, () {
                shareToSpecificApp(
                    'https://wa.me/?text=${Uri.encodeComponent(shareText)}');
              }),
              buildShareOption(Assets.images.facebook.path, () {
                shareToSpecificApp(
                    'https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(shareText)}');
              }),
              buildShareOption(Assets.images.telegram.path, () {
                shareToSpecificApp(
                    'https://telegram.me/share/url?url=${Uri.encodeComponent(shareText)}');
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildShareOption(String assetPath, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Image.asset(
        assetPath,
        height: 45,
        width: 45,
        fit: BoxFit.fill,
      ),
    );
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar(
      'Copied!',
      'Referral code copied to clipboard',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    controller.copied.value = true;
  }

  void shareToSpecificApp(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void _shareViaEmail(String shareText) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: '',
      query: Uri.encodeQueryComponent(
        'subject=EPT Referral Code&body=$shareText',
      ),
    );

    if (await canLaunch(emailLaunchUri.toString())) {
      await launch(emailLaunchUri.toString());
    } else {
      throw 'Could not launch $emailLaunchUri';
    }
  }
   Widget buildSkeleton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: double.infinity,
        height: 20.0,
        color: Colors.grey[300],
      ),
    );
  }
}

