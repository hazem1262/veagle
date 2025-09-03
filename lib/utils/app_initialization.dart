import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/di/service_locator.dart';

class AppInitialization {
  static Future<void> initializeApp() async {
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    ServiceLocator.init();
  }
}