import 'package:exam_prep_tool/app/modules/network_page/controllers/network_page_controller.dart';
import 'package:exam_prep_tool/app/modules/zoom/zoom_auth-service.dart';
import 'package:exam_prep_tool/app/routes/app_pages.dart';
import 'package:exam_prep_tool/app/utils/initial_bindings.dart';
import 'package:exam_prep_tool/app/utils/pref_utis.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  // MediaKit.ensureInitialized();
  Get.put(NetworkPageController());
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(PrefUtils(), permanent: true);
  WidgetsFlutterBinding.ensureInitialized();

  // GetX Services aur Utils
  await Get.putAsync(() => ZoomService().init());
  Get.put(PrefUtils(), permanent: true);
  Get.put(NetworkPageController());
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: InitialBindings(),
    ),
  );
}
//////////////////////////////////////////
//////////////
// import 'package:exam_prep_tool/subs.page.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "Subscription Demo",
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomePage(),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Home')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const SimpleSubscriptionPage(),
//               ),
//             );
//           },
//           child: const Text('Go to Subscription Page'),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'dart:io';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Zoom Meeting App',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//         useMaterial3: true,
//       ),
//       home: const ZoomMeetingScreen(),
//     );
//   }
// }

// class ZoomMeetingScreen extends StatefulWidget {
//   const ZoomMeetingScreen({super.key});

//   @override
//   State<ZoomMeetingScreen> createState() => _ZoomMeetingScreenState();
// }

// class _ZoomMeetingScreenState extends State<ZoomMeetingScreen> {
//   static const platform = MethodChannel('zoom_meeting');

//   final TextEditingController _meetingIdController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _tokenController = TextEditingController();

//   // Backend URL - Yahan apna backend URL daalein
//   final String backendUrl = 'https://your-backend.com/api/zoom/token';

//   final String zoomClientId = 'qbqgQd6gRiqpCU6F34uNag';
//   final String zoomClientSecret = 'bD12VWuCDuoa6LerLRUj4h21KfR6yHu6';
//   bool _isLoading = false;
//   bool _isZoomInitialized = false;

//   @override
//   void initState() {
//     super.initState();
//     _initZoomSDK();
//     _setupMeetingStatusListener();
//   }

//   void _setupMeetingStatusListener() {
//     platform.setMethodCallHandler((call) async {
//       if (call.method == 'onMeetingStatus') {
//         final args = call.arguments as Map;
//         final status = args['status'] as String;
//         final stateCode = args['stateCode'] as int;

//         print('🔔 ZOOM STATUS: $status, CODE: $stateCode');

//         if (status == 'WAITING_ROOM') {
//           print('⏳ Aap Waiting Room mein hain. Host ko admit karne kahein.');
//           _showMessage('Waiting room mein hain...');
//         } else if (status == 'IN_MEETING') {
//           print('🎉 Meeting Start Ho Gayi!');
//           _showMessage('Meeting join ho gayi!');
//         } else if (status == 'ENDED') {
//           print('🔴 Meeting khatam ho gayi');
//           _showMessage('Meeting end ho gayi');
//         }
//       } else if (call.method == 'onMeetingError') {
//         final args = call.arguments as Map;
//         final errorCode = args['errorCode'] as int;
//         final errorMessage = args['errorMessage'] as String;

//         print('❌❌❌ MEETING ERROR: $errorMessage (Code: $errorCode)');
//         _showMessage('❌ Error: $errorMessage');
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _meetingIdController.dispose();
//     _passwordController.dispose();
//     _nameController.dispose();
//     _tokenController.dispose();
//     super.dispose();
//   }

//   Future<void> _initZoomSDK() async {
//     // 1. Add this delay to wait for the Native bridge
//     await Future.delayed(const Duration(milliseconds: 800));

//     print('🔄 Initializing Zoom SDK...');
//     try {
//       // 2. Wrap in a check to ensure we don't init twice
//       if (_isZoomInitialized) return;

//       await platform.invokeMethod('initZoom', {
//         'sdkKey': zoomClientId,
//         'sdkSecret': zoomClientSecret,
//       });

//       print('✅ SDK Initialized Successfully');
//       if (mounted) setState(() => _isZoomInitialized = true);
//     } catch (e) {
//       print('❌ SDK Initialization Failed: $e');
//       _showMessage('SDK Initialization Problem: $e');
//     }
//   }
//   // Future<void> _initZoomSDK() async {
//   //   print('🔄 Initializing Zoom SDK...');
//   //   print('📋 Client ID: $zoomClientId');
//   //   print('🔐 Client Secret: ${zoomClientSecret.substring(0, 5)}...');

//   //   try {
//   //     await platform.invokeMethod('initZoom', {
//   //       'sdkKey': zoomClientId,
//   //       'sdkSecret': zoomClientSecret,
//   //     });
//   //     print('✅ SDK Initialized Successfully');
//   //     setState(() => _isZoomInitialized = true);
//   //   } catch (e) {
//   //     print('❌ SDK Initialization Failed: $e');
//   //     if (e.toString().contains("error")) {
//   //       _showMessage('SDK Initialization Problem');
//   //     }
//   //   }
//   // }

//   Future<void> _requestPermissions() async {
//     await Permission.camera.request();
//     await Permission.microphone.request();
//   }

//   Future<String?> _fetchTokenFromBackend(String meetingId) async {
//     try {
//       print('🌐 Fetching token from backend...');
//       final response = await http.post(
//         Uri.parse(backendUrl),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'meetingNumber': meetingId,
//           // Add any other required fields
//         }),
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final token = data['token'] ?? data['jwt'] ?? data['zak'];
//         print('✅ Token received from backend');
//         return token;
//       } else {
//         print('❌ Backend error: ${response.statusCode}');
//         return null;
//       }
//     } catch (e) {
//       print('❌ Network error: $e');
//       return null;
//     }
//   }

//   Future<void> _joinMeeting() async {
//     if (_meetingIdController.text.isEmpty || _nameController.text.isEmpty) {
//       _showMessage('Meeting ID aur Name zaruri hai');
//       return;
//     }

//     setState(() => _isLoading = true);
//     await _requestPermissions();

//     // Agar token field khali hai, backend se fetch karo
//     String? token = _tokenController.text.trim();
//     if (token.isEmpty) {
//       _showMessage('Backend se token fetch ho raha hai...');
//       token = await _fetchTokenFromBackend(_meetingIdController.text);
//       if (token != null) {
//         setState(() => _tokenController.text = token!);
//       }
//     }

//     final useToken = token != null && token.isNotEmpty;

//     print('\n📡 ========== JOIN MEETING REQUEST ==========');
//     print('🎯 Meeting ID: ${_meetingIdController.text}');
//     print('👤 Display Name: ${_nameController.text}');
//     print('🔑 Auth Type: ${useToken ? "JWT Token" : "Password"}');
//     if (useToken) {
//       print('🎫 Token: ${token!.substring(0, 20)}...');
//     }
//     print('===========================================\n');

//     try {
//       if (useToken) {
//         await platform.invokeMethod('joinMeetingWithToken', {
//           'meetingNumber': _meetingIdController.text,
//           'displayName': _nameController.text,
//           'token': token,
//         });
//       } else {
//         await platform.invokeMethod('joinMeeting', {
//           'meetingNumber': _meetingIdController.text,
//           'displayName': _nameController.text,
//           'password': _passwordController.text,
//         });
//       }
//       print('✅ Join request sent successfully');
//       _showMessage('Meeting join ho rahi hai...');
//     } catch (e) {
//       print('❌ Join failed: $e');
//       _showMessage('Error: $e');
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   void _showMessage(String message) {
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text(message)));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Zoom Meeting ${_isZoomInitialized ? "(Native)" : ""}'),
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//       ),
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 40),
//                 const Icon(Icons.video_call, size: 80, color: Colors.blue),
//                 const SizedBox(height: 20),
//                 Text(
//                   _isZoomInitialized
//                       ? 'Zoom Meeting (Native SDK)'
//                       : 'Zoom Meeting',
//                   style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: _isZoomInitialized
//                         ? Colors.green[100]
//                         : Colors.blue[100],
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     _isZoomInitialized
//                         ? '✅ Native SDK Ready'
//                         : '⏳ Initializing...',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: _isZoomInitialized ? Colors.green : Colors.blue,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//                 TextField(
//                   controller: _nameController,
//                   enabled: !_isLoading,
//                   enableInteractiveSelection: false,
//                   decoration: const InputDecoration(
//                     labelText: 'Aapka Naam',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.person),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 TextField(
//                   controller: _meetingIdController,
//                   enabled: !_isLoading,
//                   enableInteractiveSelection: false,
//                   decoration: const InputDecoration(
//                     labelText: 'Meeting ID',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.meeting_room),
//                   ),
//                   keyboardType: TextInputType.number,
//                 ),
//                 const SizedBox(height: 16),
//                 TextField(
//                   controller: _tokenController,
//                   enabled: !_isLoading,
//                   decoration: const InputDecoration(
//                     labelText: 'JWT Token (Backend se)',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.vpn_key),
//                     hintText: 'eyJhbGc...',
//                   ),
//                   maxLines: 2,
//                 ),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Ya',
//                   style: TextStyle(color: Colors.grey),
//                 ),
//                 const SizedBox(height: 12),
//                 TextField(
//                   controller: _passwordController,
//                   enabled: !_isLoading,
//                   decoration: const InputDecoration(
//                     labelText: 'Password (optional)',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.lock),
//                   ),
//                   obscureText: true,
//                 ),
//                 const SizedBox(height: 24),
//                 ElevatedButton(
//                   onPressed: _isLoading ? null : _joinMeeting,
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size(double.infinity, 50),
//                     backgroundColor: Colors.blue,
//                     foregroundColor: Colors.white,
//                   ),
//                   child: const Text(
//                     'Join Meeting',
//                     style: TextStyle(fontSize: 18),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Text(
//                   _isZoomInitialized
//                       ? 'Note: Meeting app ke andar khulegi (Native SDK)'
//                       : 'Note: SDK initialize ho raha hai...',
//                   style: const TextStyle(color: Colors.grey, fontSize: 12),
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//           ),
//           if (_isLoading)
//             Container(
//               color: Colors.black54,
//               child: const Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     CircularProgressIndicator(
//                       valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                     ),
//                     SizedBox(height: 16),
//                     Text(
//                       'Loading...',
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }
