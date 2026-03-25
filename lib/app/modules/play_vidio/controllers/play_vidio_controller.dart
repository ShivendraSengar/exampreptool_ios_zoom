// ignore_for_file: avoid_print, deprecated_member_use

import 'package:chewie/chewie.dart';
import 'package:exam_prep_tool/app/modules/login_screen/controllers/login_screen_controller.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:exam_prep_tool/app/widgets/watermark_page.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';

class PlayVidioController extends GetxController {
  VideoPlayerController? vidioplayer;
  var play = false.obs;

  final PrefUtils foget = Get.find();
  final email = Get.arguments;
  final playlist = Get.arguments;
  final LoginScreenController logincontroller = Get.find();

  ChewieController? schewieController;

  late VideoPlayerController videoPlayerController;
  ChewieController? chewieController;
  //  final videoPlayerController =
  //       VideoPlayerController.network(imageUrl + playlist);

  final telegramIconPressed = false.obs;

  @override
  void onInit() {
    super.onInit();
    videoPlayerController = VideoPlayerController.network(
      imageUrl + playlist,
    );

    videoPlayerController.initialize().then((_) {
      chewieController = ChewieController(
        videoPlayerController: videoPlayerController,
        autoPlay: false,
        looping: false,
        cupertinoProgressColors: ChewieProgressColors(
          playedColor: Colors.blue,
          handleColor: const Color.fromARGB(255, 26, 2, 207),
          backgroundColor: Colors.grey,
          bufferedColor: Colors.lightGreen,
        ),
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.blue,
          handleColor: const Color.fromARGB(255, 26, 2, 207),
          backgroundColor: Colors.grey,
          bufferedColor: Colors.lightGreen,
        ),
        // ignore: sized_box_for_whitespace
        overlay: Container(
          height: 500,
          width: 1500,
          child: Watarmark(
            title: logincontroller.email.text,
            rowCount: 2,
            columnCount: 3,
            text: foget.getMobile().toString(),
          ),
        ),
      );
      update(); // Notifies UI
    });
  }

  void onTelegramIconPressed() {
    telegramIconPressed.value = true;
    print("Telegram button pressed");
  }

  @override
  void onClose() {
    videoPlayerController.dispose();
    chewieController?.dispose();
    super.onClose();
  }
}
