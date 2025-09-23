import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:veagle/utils/notifications/local_notifications.dart';
import 'package:veagle/utils/notifications/notifications_center.dart';

void initPushNotifications() async {
  await requestPermissions();

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    debugPrint('Got a message whilst in the foreground!');
    debugPrint('Message data: ${message.data.toString()}');
    debugPrint("onMessage: $message");

    showLocalNotification(message);
    if (message.notification != null) {
      debugPrint('Message also contained a notification: title: ${message.notification?.title} body: ${message.notification?.body}');
    }
    handleForegroundNotification(data: message.data, title: message.notification?.title, body: message.notification?.body);
  });

  // handle background messages
  FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);

  /*// handle ios notifications while in foreground
  FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true, // Required to display a heads up notification
    badge: true,
    sound: true,
  );*/
}

void checkIfAppWasOpenedFromNotification() async {
  // Check if the app was opened from a notification
  RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    debugPrint('App opened from a notification: ${initialMessage.data}');
    handleNotificationClickedOrAppOpenedFromNotification(initialMessage.data);
  }

  // Also handle the case when the app is in background and opened via notification
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    debugPrint('App opened from a notification while in background: ${message.data}');
    handleNotificationClickedOrAppOpenedFromNotification(message.data);
  });
}
Future<void> requestPermissions() async {
  if (Platform.isIOS) {
    final settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false, // make sure sounds & banners are allowed
    );

    // Ensure notifications show while the app is in foreground too:
    // as app depend on local notifications to show in foreground, no need to set this
    /*await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, badge: true, sound: true,
    );*/
    debugPrint('Notification permission status: ${settings.authorizationStatus}');
  } else {
    // Android
    // On API < 33 this will no-op (permission is granted at install time).
    final status = await Permission.notification.request();
    debugPrint('Notification permission status: $status');
  }
}

Future<void> myBackgroundMessageHandler(RemoteMessage message) async {
  debugPrint("Push notifications message received while in back ground");
}
