import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:veagle/utils/notifications/notifications_center.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

void initLocalNotification() async {
  // initialise the plugin. app_icon needs to be a added as a drawable resource to the Android head project
  const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/launcher_icon');

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: DarwinInitializationSettings(),
  );

  final results = await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveBackgroundNotificationResponse: localNotificationsBackgroundMessageHandler,
    onDidReceiveNotificationResponse: (notificationResponse) {
      debugPrint("local notification BackgroundNotification: ${notificationResponse.payload}");
      handleNotificationClickedOrAppOpenedFromNotification(json.decode(notificationResponse.payload ?? ''));
    },
  );

  debugPrint("local notification status: $results");
}

void checkIfAppWasOpenedFromLocalNotification() async {
  final NotificationAppLaunchDetails? notificationAppLaunchDetails = await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  if (notificationAppLaunchDetails != null) {
    if (notificationAppLaunchDetails.didNotificationLaunchApp) {
      handleNotificationClickedOrAppOpenedFromNotification(json.decode(notificationAppLaunchDetails.notificationResponse?.payload ?? ''));
    }
  }
}
void localNotificationsBackgroundMessageHandler(NotificationResponse? notificationResponse) async {
  debugPrint("localNotificationsBackgroundMessageHandler");
  debugPrint("inside back ground handler");
}

Future<void> showLocalNotification(RemoteMessage message) async {
  debugPrint("showLocalNotification");
  debugPrint("show local notification, message: ${message.data}");
  // print("show local notification, encoded message: ${json.encode(message.notification)}");
  const AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
    _veagleChannelId,
    _veagleChannelName,
    channelDescription: _veagleChannelDescription,
    importance: Importance.max,
    priority: Priority.high,
  );
  const NotificationDetails platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics);
  Map<String, dynamic> payload = {"title": message.notification?.title, "body": message.notification?.body};
  payload.addAll(message.data);
  await flutterLocalNotificationsPlugin.show(
    0,
    message.notification?.title,
    message.notification?.body,
    platformChannelSpecifics,
    payload: json.encode(payload),
  );
}

const _veagleChannelId = "Veagle Channel Id";
const _veagleChannelName = "New Record";
const _veagleChannelDescription = "receive match videos notifications and updates";

// required for android 13
requestAndroidNotificationPermission() {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
}
