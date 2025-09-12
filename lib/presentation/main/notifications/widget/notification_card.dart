
import 'package:flutter/material.dart' hide Notification;
import 'package:veagle/data/remote/notifications/models/notification/notification.dart' ;
import 'package:veagle/utils/theme/app_theme.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard(this.notification, {super.key});
  final Notification notification;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(notification.title ?? '', style: dmSansRegular(color: Colors.white, fontSize: 17),),
      ],
    );
  }
}
