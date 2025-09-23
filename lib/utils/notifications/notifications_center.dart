import 'package:flutter/material.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

void handleForegroundNotification({required Map<String, dynamic>? data, required String? title, required String? body}) async{
  debugPrint("handleForegroundNotification");
  // TODO (ADD LOGIC TO HANDLE FOREGROUND NOTIFICATIONS IF REQUIRED)
}

void handleNotificationClickedOrAppOpenedFromNotification(Map<String, dynamic> intent) {
  debugPrint('handleNotificationClickedOrAppOpenedFromNotification');
  debugPrint('notification clicked: $intent');
  // TODO (ADD LOGIC TO HANDLE Notification Clicked Or App Opened From Notification IF REQUIRED)
  if(intent[PushNotificationKeys.type] == NotificationActions.chatMessage) {
    Future(() {
      appRouter.navigate(NewChatRoute(friendUUID: intent[PushNotificationKeys.senderUuid]));
    });
  }
}
abstract class PushNotificationKeys {
  static const String type = 'type';
  static const String senderUuid = 'sender_uuid';
}
abstract class NotificationActions {
  static const String chatMessage = 'chat_message';
}