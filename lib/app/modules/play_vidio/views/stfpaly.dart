//// import 'package:flutter/material.dart';
//// import 'package:get/get.dart';
//// import 'package:chewie/chewie.dart';
//// import 'package:velocity_x/velocity_x.dart';
//// import '../controllers/play_vidio_controller.dart';
//// import 'package:video_player/video_player.dart';

//// class CustomControls extends GetView<PlayVidioController> {

////   final VoidCallback onFullScreenToggle;
////   final VoidCallback onSeekForward;
////   final VoidCallback onSeekBackward;
////   final VoidCallback onPlayPauseToggle;

////   const CustomControls({
////     required this.onFullScreenToggle,
////     required this.onSeekForward,
////     required this.onSeekBackward,
////     required this.onPlayPauseToggle,
////   });

////   @override
////   Widget build(BuildContext context) {
////     final chewieController = ChewieController.of(context)!;
////     return Obx(() => Visibility(
////           visible: controller.showCustomControls.value,
////           child:

////           OrientationBuilder(builder: (context, orientation) {
////             // Get the screen width and height
////             final screenWidth = MediaQuery.of(context).size.width;
////             final screenHeight = MediaQuery.of(context).size.height;

////             // Define height and width based on orientation
////             final double height = orientation == Orientation.portrait
////                 ? screenHeight * 0.1
////                 : screenHeight * 0.2;
////             final double width = orientation == Orientation.portrait
////                 ? screenWidth * 0.8
////                 : screenWidth * 0.5;
////             return Align(
////               alignment: Alignment.bottomCenter,
////               child: SingleChildScrollView(
////                 child: Container(
////                   height: 45,
////                   width: double.infinity,
////                   color: Colors.black,
////                   alignment: Alignment.bottomCenter,
////                   child: Column(
////                     mainAxisAlignment: MainAxisAlignment.end,
////                     children: [
////                       Row(
////                         mainAxisAlignment: MainAxisAlignment.start,
////                         crossAxisAlignment: CrossAxisAlignment.start,
////                         children: [
////                           ValueListenableBuilder(
////                             valueListenable: ChewieController.of(context)
////                                 .videoPlayerController,
////                             builder: (_, VideoPlayerValue value, __) {
////                               final position = value.position;
////                               final duration = value.duration;

////                               return Text(
////                                 '${position.inHours}:${position.inMinutes.remainder(60)}:${position.inSeconds.remainder(60)}/',
////                                 style: const TextStyle(
////                                   fontSize: 16,
////                                   fontWeight: FontWeight.bold,
////                                   color: Vx.white,
////                                 ),
////                               );
////                             },
////                           ),
////                           ValueListenableBuilder(
////                             valueListenable: ChewieController.of(context)
////                                 .videoPlayerController,
////                             builder: (_, VideoPlayerValue value, __) {
////                               final position = value.position;
////                               final duration = value.duration;

////                               return Text(
////                                 '${duration.inHours}:${duration.inMinutes.remainder(60)}:${duration.inSeconds.remainder(60)}',
////                                 style: const TextStyle(
////                                   fontSize: 16,
////                                   fontWeight: FontWeight.bold,
////                                   color: Vx.white,
////                                 ),
////                               );
////                             },
////                           ),
////                         ],
////                       ).paddingOnly(left: 10, right: 10, bottom: 0),

////                       SizedBox(
////                         height: 2,
////                         child: ValueListenableBuilder(
////                           valueListenable: ChewieController.of(context)
////                               .videoPlayerController,
////                           builder: (_, VideoPlayerValue value, __) {
////                             final position = value.position;
////                             final duration = value.duration;

////                             return Padding(
////                               padding:
////                                   const EdgeInsets.symmetric(horizontal: 10),
////                               child: AbsorbPointer(
////                                 absorbing: orientation == Orientation.portrait,
////                                 child: Slider(
////                                   value: position.inMilliseconds
////                                       .toDouble()
////                                       .clamp(0,
////                                           duration.inMilliseconds.toDouble()),
////                                   min: 0.0,
////                                   max: duration.inMilliseconds.toDouble(),
////                                   onChanged: (value) {
////                                     final Duration newPosition =
////                                         Duration(milliseconds: value.toInt());
////                                     chewieController.videoPlayerController
////                                         .seekTo(newPosition);
////                                   },
////                                   activeColor: Colors.blue,
////                                   inactiveColor: Colors.grey,
////                                 ),
////                               ),
//// );
//// // if (orientation == Orientation.portrait)
//// //   "Seek disabled in portrait mode"
//// //       .text
//// //       .white
//// //       .size(10)
//// //       .make()
//// //       .pOnly(bottom: 4)

////                           },
////                         ),
////                       ),
////                       Obx(
////                         () => Container(
////                           height: 20,
////                           width: double.infinity,
////                           child: Row(
////                             mainAxisAlignment: MainAxisAlignment.start,
////                             children: [
////                               IconButton(
////                                 onPressed: onSeekBackward,
////                                 icon: const Icon(
////                                   Icons.fast_rewind,
////                                   color: Vx.white,
////                                   size: 16,
////                                 ),
////                               ),
////                               const SizedBox(width: 1),
////                               IconButton(
////                                 onPressed: () {
////                                   onPlayPauseToggle();
////                                   controller.toggleCouponSection();
////                                 },
////                                 icon: Icon(
////                                   controller.play.value
////                                       ? Icons.play_arrow
////                                       : Icons.pause,
////                                   color: Vx.white,
////                                   size: 16,
////                                 ),
////                               ),
////                               IconButton(
////                                 onPressed: onSeekForward,
////                                 icon: const Icon(
////                                   Icons.fast_forward,
////                                   color: Vx.white,
////                                   size: 16,
////                                 ),
////                               ),
////                               Container(
////                                 width: 100,
////                                 child: Slider(
////                                   value: controller.volume.value,
////                                   min: 0.0,
////                                   max: 1.0,
////                                   onChanged: (value) {
////                                     controller.setVolume(value);
////                                   },
////                                   activeColor: Colors.blue,
////                                   inactiveColor: Colors.grey,
////                                 ),
////                               ),
////                               IconButton(
////                                 onPressed: () {
////                                   controller.toggleMute();
////                                 },
////                                 icon: Icon(
////                                   controller.muted.value
////                                       ? Icons.volume_off
////                                       : Icons.volume_up,
////                                   color: Colors.white,
////                                   size: 20,
////                                 ),
////                               ),
////                               SizedBox(
////                                 width: MediaQuery.sizeOf(context).width / 55,
////                               ),
////                               IconButton(
////                                 onPressed: () async {
////                                   Future.delayed(const Duration(seconds: 4),
////                                       () {
////                                     controller.showCustomControls.value == true;
////                                   });
////                                   await controller.showCustomControls();
////                                   chewieController.toggleFullScreen();
////                                 },
////                                 icon: const Icon(
////                                   Icons.fullscreen,
////                                   color: Vx.white,
////                                   size: 16,
////                                 ),
////                               )
////                               // Set visibility based on the orientation
////                               // visible: MediaQuery.of(context).orientation == Orientation.portrait,
////                             ],
////                           ).paddingOnly(left: 5, right: 5).w(500),
////                         ),
////                       )
////                     ],
////                   ),
////                 ),
////               ),
////             );
////           }),
////         ));
////   }
//// }
//import 'package:flutter/material.dart';
//import 'package:get/get.dart';
//import 'package:chewie/chewie.dart';
//import 'package:video_player/video_player.dart';
//import 'package:velocity_x/velocity_x.dart';
//import '../controllers/play_vidio_controller.dart';

//class CustomControls extends GetView<PlayVidioController> {
//  final VoidCallback onFullScreenToggle;
//  final VoidCallback onSeekForward;
//  final VoidCallback onSeekBackward;
//  final VoidCallback onPlayPauseToggle;

//  const CustomControls({
//    required this.onFullScreenToggle,
//    required this.onSeekForward,
//    required this.onSeekBackward,
//    required this.onPlayPauseToggle,
//  });

//  @override
//  Widget build(BuildContext context) {
//    final chewieController = ChewieController.of(context)!;
//    final videoController = chewieController.videoPlayerController;

//    return Obx(() => Visibility(
//          visible: controller.showCustomControls.value,
//          child: OrientationBuilder(
//            builder: (context, orientation) {
//              return Align(
//                alignment: Alignment.bottomCenter,
//                child: SingleChildScrollView(
//                  child: Container(
//                    height: 70,
//                    width: double.infinity,
//                    color: Colors.black,
//                    child: Column(
//                      mainAxisAlignment: MainAxisAlignment.end,
//                      children: [
//                        _buildTimeRow(videoController),
//                        _buildProgressSlider(videoController, chewieController),
//                        _buildControlButtons(context, chewieController),
//                      ],
//                    ),
//                  ),
//                ),
//              );
//            },
//          ),
//        ));
//  }

//  Widget _buildTimeRow(VideoPlayerController controller) {
//    return ValueListenableBuilder(
//      valueListenable: controller,
//      builder: (_, VideoPlayerValue value, __) {
//        final pos = value.position;
//        final dur = value.duration;
//        return Row(
//          mainAxisAlignment: MainAxisAlignment.start,
//          children: [
//            _buildTimeText(pos),
//            const Text("/", style: TextStyle(color: Colors.white)),
//            _buildTimeText(dur),
//          ],
//        ).paddingSymmetric(horizontal: 10);
//      },
//    );
//  }

//  Widget _buildTimeText(Duration time) {
//    final twoDigits = (int n) => n.toString().padLeft(2, '0');
//    final timeStr =
//        '${time.inHours}:${twoDigits(time.inMinutes.remainder(60))}:${twoDigits(time.inSeconds.remainder(60))}';
//    return Text(
//      timeStr,
//      style: const TextStyle(
//          fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
//    );
//  }

//  Widget _buildProgressSlider(
//      VideoPlayerController controller, ChewieController chewieController) {
//    return SizedBox(
//      height: 2,
//      child: ValueListenableBuilder(
//        valueListenable: controller,
//        builder: (_, VideoPlayerValue value, __) {
//          return Slider(
//            thumbColor: const Color.fromARGB(255, 10, 34, 77),
//            value: value.position.inMilliseconds.toDouble(),
//            min: 0.0,
//            max: value.duration.inMilliseconds
//                .toDouble()
//                .clamp(0, double.infinity),
//            onChanged: (val) {
//              controller.seekTo(Duration(milliseconds: val.toInt()));
//            },
//            activeColor: Colors.blue,
//            inactiveColor: Colors.grey,
//          );
//        },
//      ),
//    );
//  }

//// /// Button Controls
//  Widget _buildControlButtons(
//      BuildContext context, ChewieController chewieController) {
//    return Obx(() => Container(
//          height: 40,
//          width: double.infinity,
//          child: Row(
//            children: [
//              _iconBtn(Icons.fast_rewind, onSeekBackward),
//              _iconBtn(
//                controller.play.value ? Icons.play_arrow : Icons.pause,
//                () {
//                  onPlayPauseToggle();
//                  controller.toggleCouponSection();
//                },
//              ),
//              _iconBtn(Icons.fast_forward, onSeekForward),
//              _buildVolumeSlider(),
//              _iconBtn(
//                controller.muted.value ? Icons.volume_off : Icons.volume_up,
//                controller.toggleMute,
//              ),
//              SizedBox(width: MediaQuery.sizeOf(context).width / 40),
//              _iconBtn(Icons.fullscreen, () {
//                Future.delayed(const Duration(seconds: 4), () {
//                  controller.showCustomControls.value = true;
//                });
//                onFullScreenToggle();
//              }),
//            ],
//          ).paddingSymmetric(horizontal: 5).w(450),
//        ));
//  }

//  Widget _iconBtn(IconData icon, VoidCallback onPressed) {
//    return IconButton(
//      icon: Icon(icon, color: Colors.white, size: 16),
//      onPressed: onPressed,
//    );
//  }
//  // Volume Slider

//  Widget _buildVolumeSlider() {
//    return SizedBox(
//      width: 100,
//      child: Slider(
//        value: controller.volume.value,
//        min: 0.0,
//        max: 1.0,
//        onChanged: controller.setVolume,
//        activeColor: Colors.blue,
//        inactiveColor: Colors.grey,
//      ),
//    );
//  }
//}
////