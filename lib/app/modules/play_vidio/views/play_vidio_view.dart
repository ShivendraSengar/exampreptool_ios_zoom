import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:chewie/chewie.dart';
import '../controllers/play_vidio_controller.dart';

class PlayVidioView extends GetView<PlayVidioController> {
  const PlayVidioView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return

//
// ///////////////////////////////////
        GetBuilder<PlayVidioController>(
      init: PlayVidioController(),
      builder: (controller) {
        return Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(gradient: lineargrdient),
            child: SafeArea(
                child: Scaffold(
              appBar: AppBar(title: const Text("")),
              body: controller.chewieController != null &&
                      controller.videoPlayerController.value.isInitialized
                  ? Stack(
                      alignment: Alignment.topLeft,
                      children: [
                        Chewie(controller: controller.chewieController!),
                        //GestureDetector(
                        //  onTap: () async {
                        //    // Telegram URL
                        //    const String telegramUrl =
                        //        'https://t.me/+LnG8dEsFUnpiMDBl';

                        //    // Check if the Telegram URL can be launched
                        //    if (await canLaunch(telegramUrl)) {
                        //      // Launch the Telegram URL
                        //      await launch(telegramUrl);
                        //    } else {
                        //      // If the URL can't be launched, show an error message
                        //      print('Could not launch Telegram URL');
                        //    }
                        //  },
                        //  child: const Positioned(
                        //      top: 10,
                        //      left: 10,
                        //      child: Icon(
                        //        Icons.telegram,
                        //        color: Colors.white,
                        //      )).paddingOnly(left: 10, top: 30),
                        //),
                      ],
                    )
                  : const Center(child: CircularProgressIndicator()),
            )));
      },
    );
  }
}
