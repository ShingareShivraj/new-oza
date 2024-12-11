import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class ShareApkButton extends StatelessWidget {
  const ShareApkButton({Key? key}) : super(key: key);

  Future<void> _shareApk() async {
    final apkPath = await ApkHelper.getApkPath();

    if (apkPath != null && File(apkPath).existsSync()) {
      final file = XFile(apkPath);
      await SharePlus.instance.share(ShareParams(
        text: 'Here is my app APK!',
        files: [file],
      ));
    } else {
      print('APK file not found.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _shareApk,
      child: const Text('Share APK'),
    );
  }
}

class ApkHelper {
  static const _channel = MethodChannel('com.example.oza/apk');

  /// Returns the full APK path or null on failure
  static Future<String?> getApkPath() async {
    try {
      final String? apkPath = await _channel.invokeMethod('getApkPath');
      return apkPath;
    } on PlatformException catch (e) {
      print('Failed to get APK path: ${e.message}');
      return null;
    }
  }
}
