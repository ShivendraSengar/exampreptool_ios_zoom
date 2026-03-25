import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/network_page_controller.dart';

class NetworkPageView extends GetView<NetworkPageController> {
  const NetworkPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        // appBar: AppBar(
        //   title: const Text('NetworkPageView'),
        //   centerTitle: true,
        // ),
        body: Center(
      child: SizedBox(
        height: 600,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off, size: 80, color: Colors.grey),
            SizedBox(height: 20),
            Text(
              'No Internet Connection',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ));
  }
}
