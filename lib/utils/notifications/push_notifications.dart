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
  FirebaseMessaging.onMessageOpenedApp.listen((remoteMessage) {
    handleNotificationClickedOrAppOpenedFromNotification(remoteMessage.data);
  });
}

Future<void> requestPermissions() async {
  // final notificationSettings = await FirebaseMessaging.instance.requestPermission();

  final status = await Permission.notification.request();
  debugPrint('Notification permission status: $status');
}

Future<void> myBackgroundMessageHandler(RemoteMessage message) async {
  debugPrint("Push notifications message received while in back ground");
}
