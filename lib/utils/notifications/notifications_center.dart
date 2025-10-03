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

/*
* share video push notification sample data:
* Message data: {thumbnail_path: https://veagle-uploads.s3.eu-central-1.amazonaws.com/uploads/players/1GCkRAHHOT6QsfACawXCOQj2UWMb6d0axnZAWgwb.jpg, video_request_id: 40, video_path: https://veagle-uploads.s3.eu-central-1.amazonaws.com/uploads/court_videos/IMG_9326.MP4, sender_uuid: cd98008f-8a2d-4e65-b84a-d4dd268286a8, sender_name: ola, sender_photo: https://veagle-uploads.s3.eu-central-1.amazonaws.com/uploads/players/qva3F33pvaogR1JL37UNGcdS2DUjzMRSitCSNiTa.jpg}
* */