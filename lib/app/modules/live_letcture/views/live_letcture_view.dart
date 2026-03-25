import 'package:exam_prep_tool/app/data/modal/buycourses_modal.dart';
import 'package:exam_prep_tool/app/modules/live_letcture/views/upcoming_view.dart';
import 'package:exam_prep_tool/app/themes/app_style.dart';
import 'package:exam_prep_tool/app/widgets/custom_colors.dart';
import 'package:exam_prep_tool/app/widgets/custom_shimmer.dart';
import 'package:exam_prep_tool/app/widgets/custom_widgets.dart';
import 'package:exam_prep_tool/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:velocity_x/velocity_x.dart';
// import 'package:flutter_zoom_sdk/zoom_view.dart';
// import 'package:flutter_zoom_sdk/zoom_options.dart';
// import 'package:flutter_zoom_sdk/zoom_options.dart';
// import 'package:flutter_zoom_sdk/zoom_view.dart';

import '../controllers/live_letcture_controller.dart';

class LiveLetctureView extends GetView<LiveLetctureController> {
  const LiveLetctureView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //  ZoomOptions zoomOptions = ZoomOptions(
    //   domain: "zoom.us",
    //   appKey: "YOUR_APP_KEY",
    //   appSecret: "YOUR_APP_SECRET",

    //   // Add any other necessary options
    // );

    return DefaultTabController(
        length: 2,
        child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(gradient: lineargrdient),
            child: SafeArea(
                child: Scaffold(
                    appBar: buildAppbar(),
                    body: Container(
                      height: double.infinity,
                      width: double.infinity,
                      decoration: BoxDecoration(gradient: lineargrdient),
                      child: Column(children: [
                        "Live Lectures"
                            .toUpperCase()
                            .text
                            .textStyle(AppStyle.txtPoppinsSemiBold14White90002)
                            .make(),
                        20.heightBox,
                        //first dropdown
                        Padding(
                          padding: const EdgeInsets.only(left: 25, right: 25),
                          child: Container(
                            height: 52,
                            // width: 300,
                            decoration: BoxDecoration(
                                color: HexColor("#F3FFFF"),
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(25)),
                                border:
                                    Border.all(width: 1, color: Colors.grey)),
                            padding: const EdgeInsets.only(left: 0, right: 0),
                            // alignment: Alignment.center,
                            child: Obx(() {
                              final filteredData = controller.userdetais
                                  .where((coursedetails) =>
                                      coursedetails.active == "yes")
                                  .toList();
                              return Container(
                                height: 52,
                                // width: 380,
                                decoration: BoxDecoration(
                                  color: HexColor("#F3FFFF"),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(25)),
                                  border:
                                      Border.all(width: 1, color: Colors.grey),
                                ),
                                padding:
                                    const EdgeInsets.only(left: 8, right: 0),
                                child: DropdownButton<CourseSub>(
                                  hint: "Choose Course".text.make(),
                                  dropdownColor: Colors.grey.shade300,
                                  items: filteredData.map((CourseSub value) {
                                    return DropdownMenuItem<CourseSub>(
                                      value: value,
                                      child: Text(
                                        value.name.toString(),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  value: controller.seleectrdvalue33.value,
                                  underline: Container(color: Colors.black),
                                  isExpanded: true,
                                  icon: Container(
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    alignment: Alignment.center,
                                    height: 95,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: buttonColor,
                                    ),
                                    child: const Icon(
                                      Icons.arrow_drop_down,
                                      color: Colors.white,
                                      size: 38,
                                    ),
                                  ),
                                  onChanged: (CourseSub? newVal) {
                                    // controller.subjectList.clear();
                                    // controller.subjectList.addAll(newVal!
                                    //     .courseId!.exam!.subjects!
                                    //     .toList());
                                    if (newVal != null) {
                                      controller.selectedid.value =
                                          newVal.courseId!.id.toString();
                                      // Update the selected ID in the controller
                                      print(
                                          'Selected ID: ${controller.selectedid.value}');
                                      // Call API or perform actions with the selected value
                                      controller.livrlectures();
                                      controller.seleectrdvalue33.value =
                                          newVal;
                                    }
                                  },
                                ),
                              );
                            }),
                          ),
                        ),
                        20.heightBox,
                        Container(
                          margin: const EdgeInsets.only(left: 10, right: 10),
                          width: 600,
                          height: 45,
                          decoration: BoxDecoration(
                            border: Border.all(width: 0, color: Colors.white),
                            borderRadius: BorderRadius.circular(25.0),
                            color: Vx.white,
                          ),
                          child: TabBar(
                            indicatorPadding: const EdgeInsets.all(0),
                            labelPadding: const EdgeInsets.all(0),
                            padding: const EdgeInsets.all(00),
                            //indicatorWeight: 2.0,
                            dividerHeight: 0,
                            indicator: BoxDecoration(
                              gradient: lineargrdient,
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                            labelColor: Colors.white,
                            unselectedLabelColor: Colors.black,
                            tabs: [
                              Container(
                                alignment: Alignment.center,
                                child: const Tab(
                                  text: "Upcoming Lectures",
                                ),
                              ),
                              Container(
                                alignment: Alignment.center,
                                child: const Tab(
                                  text: "Live Lectures",
                                ),
                              ),
                            ],
                          ),
                        ).p(8).centered(),
                        const SizedBox(height: 60),
                        Expanded(
                          child: TabBarView(
                            children: [
                              SingleChildScrollView(
                                child: Column(
                                  children: [
                                    // Text("fatata${controller.vidiolist.length}"),
////////////////////////////////// upcomming lectures
                                    UpcommingliveLectures(),

//                                   Obx(
//                                     () {
//                                       return controller.isLoading.isTrue
//                                           ? BuildShimmer(
//                                               child: Column(
//                                                 children: [
//                                                   buildSkeltion(),
//                                                   buildSkeltion(),
//                                                   buildSkeltion(),
//                                                   buildSkeltion(),
//                                                 ],
//                                               ),
//                                             )
//                                           :Container(
//   height: Get.height,
//   child: ListView.builder(
//     itemCount: controller.vidiolist.length,
//     itemBuilder: (context, index) {
//       var upcomingList = controller.vidiolist[index];
//       // Get the current date and time
//       DateTime currentDate = DateTime.now();
//       // Convert the rawStartDate to DateTime
//       DateTime? videoStartDate =
//           upcomingList.timeData!.rawStartDate!.toDate();
//       // Compare the current date and time with the video start date and time
//       if (currentDate.isAfter(videoStartDate!) || upcomingList.status == "live") {
//         // If current date and time is after video start date and time, return a SizedBox
//         return SizedBox(
//           // You can put your desired widget here
//         );
//       } else {
//         // If current date and time is not after video start date and time, return the Card
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Card(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                  10.widthBox,
//                 Column(
//                   children: [

//                     Container(
//                       child: Text('${upcomingList.subject}'),
//                     ),
//                     Text('${controller.formatTime(videoStartDate)}'),
//                   ],
//                 ),
//                 8 .widthBox,
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: const BoxDecoration(
//                     color: Color.fromARGB(255, 93, 56, 225),
//                     borderRadius: BorderRadius.all(
//                       Radius.circular(8),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         alignment: Alignment.center,
//                         height: 35,
//                         width: 80,
//                         decoration: const BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.all(Radius.circular(8))),
//                         padding: const EdgeInsets.all(5),
//                         child: Row(
//                           children: [
//                             Image.asset(
//                               Assets.images.liveIcons.path,
//                               width: 70,
//                               fit: BoxFit.cover,
//                               height: 35,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         children: [
//                           Text('${upcomingList.title}'),
//                           SizedBox(height: 4),
//                           Text('${controller.formatDate(videoStartDate)}'),
//                           SizedBox(height: 10),
//                           Container(
//                             height: 35,
//                             width: 120,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                               borderRadius: const BorderRadius.all(
//                                 Radius.circular(8),
//                               ),
//                               color: HexColor("#DC0000"),
//                             ),
//                             child: Text("${upcomingList.status}"),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         );
//       }
//     },
//   ),
// );
//                                     },
//                                   )

//                                 ],
//                               ),
//                             ),
                                    ////////////////////////////////////////////////////////////  live lectures
                                    ///
                                    ///
                                    Obx(
                                      () {
                                        return controller.isLoading.isTrue
                                            ? BuildShimmer(
                                                child: Column(
                                                  children: [
                                                    buildSkeltion(),
                                                    buildSkeltion(),
                                                    buildSkeltion(),
                                                    buildSkeltion(),
                                                  ],
                                                ),
                                              )
                                            : Container(
                                                height: Get.height,
                                                child: ListView.builder(
                                                    itemCount: controller
                                                        .vidiolist.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      var upcommimglist =
                                                          controller
                                                              .vidiolist[index];
                                                      return Card(
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Column(
                                                              children: [
                                                                // ignore: avoid_unnecessary_containers

                                                                Container(
                                                                  child: Text(
                                                                      '${upcommimglist.subject}'),
                                                                ),
                                                                Text(controller.formatTime(
                                                                    upcommimglist
                                                                        .timeData!
                                                                        .rawStartDate!
                                                                        .toDate())),
                                                              ],
                                                            ),
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(9),
                                                              decoration:
                                                                  const BoxDecoration(
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        93,
                                                                        56,
                                                                        225),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .all(
                                                                  Radius
                                                                      .circular(
                                                                          8),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Container(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    height: 35,
                                                                    width: 80,
                                                                    decoration: const BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        borderRadius:
                                                                            BorderRadius.all(Radius.circular(8))),
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            5),
                                                                    child: Row(
                                                                      children: [
                                                                        Image
                                                                            .asset(
                                                                          Assets
                                                                              .images
                                                                              .liveIcons
                                                                              .path,
                                                                          width:
                                                                              70,
                                                                          fit: BoxFit
                                                                              .cover,
                                                                          height:
                                                                              35,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Column(
                                                                    children: [
                                                                      Text(
                                                                          '${upcommimglist.title}'),
                                                                      4.heightBox,
                                                                      Text(
                                                                          '${controller.formatDate(upcommimglist.timeData!.rawStartDate!.toDate())}'),
                                                                      10.heightBox,
                                                                      GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            // Open Zoom meeting here
                                                                            // joinMeeting(context);
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                35,
                                                                            width:
                                                                                120,
                                                                            alignment:
                                                                                Alignment.center,
                                                                            decoration: BoxDecoration(
                                                                                borderRadius: const BorderRadius.all(
                                                                                  Radius.circular(8),
                                                                                ),
                                                                                color: HexColor("#DC0000")),
                                                                            child:
                                                                                Text("join"),
                                                                          ))
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ).p(10).expand(),
                                                          ],
                                                        ).p(10),
                                                      ).p(5);
                                                    }),
                                              );
                                      },
                                    )
                                  ],
                                ),
                              ),
                              //           Padding(
                              //   padding: const EdgeInsets.all(16.0),
                              //   child: Builder(
                              //     builder: (context) {
                              //       // The basic Material Design action button.
                              //       return ElevatedButton(
                              //         style: ElevatedButton.styleFrom(
                              //           primary: Colors.blue, // background
                              //           onPrimary: Colors.white, // foreground
                              //         ),
                              //         onPressed: () => {
                              //           // {joinMeeting(context)}
                              //         },
                              //         child: const Text('Join'),
                              //       );
                              //     },
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ]),
                    )))));
  }
//  void _joinMeeting() {
//     ZoomOptions zoomOptions = ZoomOptions(
//       domain: "zoom.us",
//       appKey: "YOUR_APP_KEY",
//       appSecret: "YOUR_APP_SECRET",
//       // Add any other necessary options
//     );

//     // Replace meetingNumber and meetingPassword with actual values
//     ZoomView().initZoom(zoomOptions).then((result) {
//       if (result == 0) {
//         print("Zoom SDK initialized successfully");
//         var s = "meetingPassword";
//         ZoomView().joinMeeting("meetingNumber" as ZoomMeetingOptions, ).then((joinResult) {
//           if (joinResult == 0) {
//             print("Successfully joined the meeting");
//           } else {
//             print("Failed to join the meeting");
//           }
//         });
//       } else {
//         print("Failed to initialize Zoom SDK");
//       }
//     });
//   }
//  void joinMeeting(BuildContext context) {
//     bool _isMeetingEnded(String status) {
//       var result = false;

//       if (Platform.isAndroid) {
//         result = status == "MEETING_STATUS_DISCONNECTING" ||
//             status == "MEETING_STATUS_FAILED";
//       } else {
//         result = status == "MEETING_STATUS_IDLE";
//       }

//       return result;
//     }

//     if (controller.meetingIdController.text.isNotEmpty &&
//        controller. meetingPasswordController.text.isNotEmpty) {
//       ZoomOptions zoomOptions = ZoomOptions(
//         domain: "zoom.us",
//         appKey: "XKE4uWfeLwWEmh78YMbC6mqKcF8oM4YHTr9I", //API KEY FROM ZOOM
//         appSecret:
//             "bT7N61pQzaLXU6VLj9TVl7eYuLbqAiB0KAdb", //API SECRET FROM ZOOM
//       );
//       var meetingOptions = ZoomMeetingOptions(
//           userId: 'username',

//           /// pass username for join meeting only --- Any name eg:- EVILRATT.
//           meetingId:controller. meetingIdController.text,

//           /// pass meeting id for join meeting only
//           meetingPassword:controller. meetingPasswordController.text,

//           /// pass meeting password for join meeting only
//           disableDialIn: "true",
//           disableDrive: "true",
//           disableInvite: "true",
//           disableShare: "true",
//           disableTitlebar: "false",
//           viewOptions: "true",
//           noAudio: "false",
//           noDisconnectAudio: "false");

//       var zoom = ZoomView();
//       zoom.initZoom(zoomOptions).then((results) {
//         if (results[0] == 0) {
//           zoom.onMeetingStatus().listen((status) {
//             if (kDebugMode) {
//               print(
//                   "[Meeting Status Stream] : " + status[0] + " - " + status[1]);
//             }
//             if (_isMeetingEnded(status[0])) {
//               if (kDebugMode) {
//                 print("[Meeting Status] :- Ended");
//               }
//             controller.  timer!.cancel();
//             }
//           });
//           if (kDebugMode) {
//             print("listen on event channel");
//           }
//           zoom.joinMeeting(meetingOptions).then((joinMeetingResult) {
//           controller.  timer = Timer.periodic(const Duration(seconds: 2), (timer) {
//               zoom.meetingStatus(meetingOptions.meetingId!).then((status) {
//                 if (kDebugMode) {
//                   print("[Meeting Status Polling] : " +
//                       status[0] +
//                       " - " +
//                       status[1]);
//                 }
//               });
//             });
//           });
//         }
//       }).catchError((error) {
//         if (kDebugMode) {
//           print("[Error Generated] : " + error);
//         }
//       });
//     } else {
//       if (controller.meetingIdController.text.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text("Enter a valid meeting id to continue."),
//         ));
//       } else if (controller. meetingPasswordController.text.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//           content: Text("Enter a meeting password to start."),
//         ));
//       }
//     }
//   }

  buildAppbar() {
    return AppBar(
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
        //Image.asset(
        //  Assets.images.headerLogo.path,
        //  height: 40,
        //  // color: Colors.white,
        //  width: 110,
        //  fit: BoxFit.contain,
        //),
        "Exam Prep Tool"
            .text
            .size(20)
            .textStyle(AppStyle.txtPoppinsSemiBold16White90002)
            .color(Vx.white)
            .make(),
      ]),
      flexibleSpace: Container(
        decoration: BoxDecoration(gradient: lineargrdient),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          // // Get.back();
          Get.back();
        },
      ),
    );
  }
}
