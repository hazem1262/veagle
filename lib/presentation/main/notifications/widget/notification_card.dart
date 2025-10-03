
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart' hide Notification;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/notifications/models/notification/notification.dart' ;
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/presentation/shared/video_content/video_content_args/video_content_args.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/date/date_utils.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_outlined_button.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    required this.onAccept,
    required this.isAcceptLoading,
    required this.onReject,
    required this.isRejectLoading,
  });

  final Notification notification;
  final Function onAccept;
  final bool isAcceptLoading;
  final Function onReject;
  final bool isRejectLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if(notification.type == NotificationAction.videoReady) {
          if(notification.data?[NotificationKeys.videoUrl] != null) {
            appRouter.navigate(VideoContentRoute(
              videoContentArgs: VideoContentArgs(
                videoUrl: notification.data?[NotificationKeys.videoUrl],
                id: notification.data?[NotificationKeys.videoRequestId] != null ? int.parse(notification.data![NotificationKeys.videoRequestId]!.toString()) : null
              ),
            ));
          }
        } else if(notification.type == NotificationAction.chatMessage) {
          appRouter.navigate(NewChatRoute(friendUUID: notification.data?[NotificationKeys.senderUuid]));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.onIsland,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              _buildNotificationsImageOrPlaceholder(imageUrl: notification.data?[NotificationKeys.senderPhoto], size: 40),
              const SizedBox(width: 8,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start  ,
                  children: [
                    Text(notification.body ?? '', style: dmSansRegular(color: Colors.white, fontSize: 17),),
                    const SizedBox(height: 8,),
                    Text(formatDate(notification.createdAt!, format: DateHelper.yyyymmmDDHHMMA), style: dmSansRegular(color: AppColors.textTertiary, fontSize: 12),),
                    if(notificationAvailableActions.contains(notification.type))
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: VeagleSolidButton(
                                height: 36,
                                title: LocaleKeys.accept.tr(),
                                backgroundColor: AppColors.accentPrimary,
                                onPressed: () {
                                  onAccept();
                                },
                                isLoading: isAcceptLoading,
                              ),
                            ),
                            const SizedBox(width: 8,),
                            Expanded(
                              child: VeagleOutlinedButton(
                                height: 36,
                                onPressed: () {
                                  onReject();
                                },
                                isLoading: isRejectLoading,
                                child: Text(LocaleKeys.reject.tr(),),
                              ),
                            )
                          ],
                        ),
                      )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildNotificationsImageOrPlaceholder({
  required String? imageUrl,
  double size = avatarSize
}) {
  if (imageUrl != null && imageUrl.isNotEmpty) {
    return ClipOval(
      child: Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(size: size),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _placeholder(size: size, showSpinner: true);
        },
      ),
    );
  }
  return _placeholder(size: size);
}

Widget _placeholder({double size = avatarSize, bool showSpinner = false}) {
  return Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(
        color: AppColors.island,
        shape: BoxShape.circle
    ),
    child: Center(
      child: SvgPicture.asset(
        AppImages.notifications,
        colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
        width: size/2,
        height: size/2,
      ),
    ),
  );
}

const notificationAvailableActions = [
  NotificationAction.friendRequest,
  NotificationAction.videoShareRequest,
];