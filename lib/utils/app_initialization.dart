import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:veagle/di/service_locator.dart';

class AppInitialization {
  static Future<void> initializeApp() async {
    WidgetsFlutterBinding.ensureInitialized();
    MediaKit.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    ServiceLocator.init();

    if (kReleaseMode || kProfileMode) {
      // this should skip printing in release mode
      debugPrint = (String? message, {int? wrapWidth}) {};
    }
  }
}