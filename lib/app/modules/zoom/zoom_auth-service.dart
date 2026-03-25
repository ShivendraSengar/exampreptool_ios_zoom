import 'package:get/get.dart';
import 'package:flutter/services.dart';

class ZoomService extends GetxService {
  static const platform = MethodChannel('zoom_meeting');
  var isInitialized = false.obs;

  Future<ZoomService> init() async {
    await _initZoomSDK();
    return this;
  }

  Future<void> _initZoomSDK() async {
    try {
      // Zoom Credentials
      const String zoomClientId = 'qbqgQd6gRiqpCU6F34uNag';
      const String zoomClientSecret = 'bD12VWuCDuoa6LerLRUj4h21KfR6yHu6';

      await platform.invokeMethod('initZoom', {
        'sdkKey': zoomClientId,
        'sdkSecret': zoomClientSecret,
      });

      isInitialized.value = true;
      print('✅ Zoom SDK Initialized via GetX Service');
    } catch (e) {
      print('❌ Zoom SDK Init Failed: $e');
    }
  }
}
