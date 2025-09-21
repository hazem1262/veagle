import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:veagle/firebase_options.dart';
import 'package:veagle/utils/notifications/local_notifications.dart';
import 'package:veagle/utils/notifications/push_notifications.dart';
import 'package:app_badge_plus/app_badge_plus.dart';

class AppInitialization {
  static Future<void> initializeApp() async {
    WidgetsFlutterBinding.ensureInitialized();
    MediaKit.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    ServiceLocator.init();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    initPushNotifications();
    initLocalNotification();
    AppBadgePlus.updateBadge(0);
    if (kReleaseMode || kProfileMode) {
      // this should skip printing in release mode
      debugPrint = (String? message, {int? wrapWidth}) {};
    }
  }
}