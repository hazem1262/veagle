import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/notifications/notifications_viewmodel.dart';
import 'package:veagle/presentation/main/notifications/state/notifications_state.dart';
import 'package:veagle/presentation/main/notifications/widget/notification_card.dart';
import 'package:veagle/presentation/main/notifications/widget/notifications_empty_screen.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  late NotificationsViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(notificationsViewModelProvider.notifier);
    Future(() {
      viewModel.getNotificationsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    NotificationsState state = ref.watch(notificationsViewModelProvider);

    return Container(
      color: AppColors.island,
      child: Column(
        children: [
          ColoredBox(
            color: AppColors.globe,
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                Padding(
                  padding: const EdgeInsets.only(top: 24.0, bottom: 16, left: 16, right: 16),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.veagleLogo,
                        colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(LocaleKeys.notifications.tr(), style: dmSansBold(color: Colors.white, fontSize: 24),),
                      const Spacer(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: state.isLoading ? const Center(child: CircularProgressIndicator()) :
                state.notifications.isEmpty ? const NotificationsEmptyScreen() :
                    ListView.separated(
                        itemBuilder: (ctx, index) {
                          final notification = state.notifications[index];
                          return NotificationCard(
                            notification : notification,
                            onAccept: () {
                                viewModel.acceptNotification(notification);
                            },
                            isAcceptLoading: state.acceptedRequestsIds.contains(notification.id),
                            onReject: () {
                                viewModel.rejectNotification(notification);
                            },
                            isRejectLoading: state.rejectedRequestsIds.contains(notification.id),
                          );
                        },
                        separatorBuilder: (ctx, index) => const SizedBox(height: 16,),
                        itemCount: state.notifications.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    )
          )
        ],
      ),
    );
  }
}
