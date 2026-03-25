import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/scholler_test_page_controller.dart';

class SchollerTestPageView extends GetView<SchollerTestPageController> {
  const SchollerTestPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SchollerTestPageView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'SchollerTestPageView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
