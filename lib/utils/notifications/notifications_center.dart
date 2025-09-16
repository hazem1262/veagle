import 'package:flutter/material.dart';

void handleForegroundNotification({required Map<String, dynamic>? data, required String? title, required String? body}) async{
  debugPrint("handleForegroundNotification");
  // TODO (ADD LOGIC TO HANDLE FOREGROUND NOTIFICATIONS IF REQUIRED)
}

void handleNotificationClickedOrAppOpenedFromNotification(Map<String, dynamic> intent) {
  debugPrint('handleNotificationClickedOrAppOpenedFromNotification');
  debugPrint('notification clicked: $intent');
  // TODO (ADD LOGIC TO HANDLE Notification Clicked Or App Opened From Notification IF REQUIRED)
}