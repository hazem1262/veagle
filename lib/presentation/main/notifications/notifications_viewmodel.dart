import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/remote/notifications/i_notifications_repository.dart';
import 'package:veagle/data/remote/notifications/models/notification/notification.dart' as not;
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/notifications/state/notifications_state.dart';

final AutoDisposeStateNotifierProvider<NotificationsViewModel, NotificationsState> notificationsViewModelProvider = StateNotifierProvider.autoDispose<NotificationsViewModel, NotificationsState>((ref) {
  return NotificationsViewModel(
    notificationsRepository: getIt.get(),
    friendsRepository: getIt.get(),
    matchesRepository: getIt.get(),
  );
});

class NotificationsViewModel extends StateNotifier<NotificationsState> with ResponseHandler {
  NotificationsViewModel({
    required this.notificationsRepository,
    required this.friendsRepository,
    required this.matchesRepository,
  }) : super(const NotificationsState());

  final INotificationsRepository notificationsRepository;
  final IFriendsRepository friendsRepository;
  final IMatchesRepository matchesRepository;

  int page = 1;
  final notificationsScrollController = ScrollController();

  void init() {
    getNotificationsList();
    notificationsScrollController.addListener(_onNotificationsScroll);
  }

  Future<void> getNotificationsList({isReset = false}) async {
    if(isReset) {
      page = 1;
    }
    state = state.copyWith(
      isLoading: page == 1,
      isLoadingMore: page != 1
    );
    safeResponse(
      unSafeCall: () => notificationsRepository.getNotifications(page: page),
      onSuccess: (apiResponse) {
        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          notifications: page == 1 ? apiResponse.data : [...state.notifications, ...apiResponse.data],
          hasMore: (apiResponse.meta?.lastPage??0) > (apiResponse.meta?.currentPage??0)
        );
      },
      onFailed: (e) {
        state = state.copyWith(isLoading: false, isLoadingMore: false);
      });
  }

  void acceptNotification(not.Notification notification) {
    switch(notification.type) {
      case not.NotificationAction.friendRequest:
        acceptFriendRequest(notification);
        break;
      case not.NotificationAction.videoShareRequest:
        acceptVideoShareRequest(notification);
        break;
      default:
        // Handle other notification types if needed
        break;
    }
  }

  void rejectNotification(not.Notification notification) {
    switch(notification.type) {
      case not.NotificationAction.friendRequest:
        rejectFriendRequest(notification);
        break;
      case not.NotificationAction.videoShareRequest:
        rejectVideoShareRequest(notification);
        break;
      default:
        // Handle other notification types if needed
        break;
    }
  }

  void acceptFriendRequest(not.Notification notification) async {
    state = state.copyWith(
      acceptedRequestsIds: [...state.acceptedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => friendsRepository.acceptFriendRequest(userId: notification.data?[not.NotificationKeys.senderUuid] ?? ''),
      onSuccess: (response) {
        List<int> updatedAcceptedIds = List.from(state.acceptedRequestsIds)..remove(notification.id);
        List<not.Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
        markNotificationAsRead(notification);
        state = state.copyWith(
          acceptedRequestsIds: updatedAcceptedIds,
          notifications: updatedNotifications
        );
      },
      onFailed: (e) {
        List<int> updatedAcceptedIds = List.from(state.acceptedRequestsIds)..remove(notification.id);
        state = state.copyWith(
          acceptedRequestsIds: updatedAcceptedIds,
        );
      });
  }

  void rejectFriendRequest(not.Notification notification) async {
    state = state.copyWith(
      rejectedRequestsIds: [...state.rejectedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => friendsRepository.declineFriendRequest(userId: notification.data?[not.NotificationKeys.senderUuid] ?? ''),
      onSuccess: (response) {
        List<int> updatedRejectedIds = List.from(state.rejectedRequestsIds)..remove(notification.id);
        List<not.Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
        markNotificationAsRead(notification);
        state = state.copyWith(
          rejectedRequestsIds: updatedRejectedIds,
          notifications: updatedNotifications
        );
      },
      onFailed: (e) {
        List<int> updatedRejectedIds = List.from(state.rejectedRequestsIds)..remove(notification.id);
        state = state.copyWith(
          rejectedRequestsIds: updatedRejectedIds,
        );
      });
  }

  void acceptVideoShareRequest(not.Notification notification) async {
    state = state.copyWith(
      acceptedRequestsIds: [...state.acceptedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => matchesRepository.acceptShareVideo(matchId: int.parse((notification.data?[not.NotificationKeys.videoRequestId]).toString())),
      onSuccess: (response) {
        List<int> updatedAcceptedIds = List.from(state.acceptedRequestsIds)..remove(notification.id);
        List<not.Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
        markNotificationAsRead(notification);
        state = state.copyWith(
            acceptedRequestsIds: updatedAcceptedIds,
            notifications: updatedNotifications
        );
      },
      onFailed: (e) {
        List<int> updatedAcceptedIds = List.from(state.acceptedRequestsIds)..remove(notification.id);
        state = state.copyWith(
          acceptedRequestsIds: updatedAcceptedIds,
        );
      }
    );
  }

  void rejectVideoShareRequest(not.Notification notification) async {
    state = state.copyWith(
      rejectedRequestsIds: [...state.rejectedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => matchesRepository.rejectShareVideo(matchId: int.parse((notification.data?[not.NotificationKeys.videoRequestId]).toString())),
      onSuccess: (response) {
        List<int> updatedRejectedIds = List.from(state.rejectedRequestsIds)..remove(notification.id);
        List<not.Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
        markNotificationAsRead(notification);
        state = state.copyWith(
            rejectedRequestsIds: updatedRejectedIds,
            notifications: updatedNotifications
        );
      },
      onFailed: (e) {
        List<int> updatedRejectedIds = List.from(state.rejectedRequestsIds)..remove(notification.id);
        state = state.copyWith(
          rejectedRequestsIds: updatedRejectedIds,
        );
      }
    );
  }

  void markNotificationAsRead(not.Notification notification) async {
    notificationsRepository.markAsRead(notificationId: notification.id.toString());
  }

  void _onNotificationsScroll() {
    if (!notificationsScrollController.hasClients || state.isLoading || !state.hasMore) return;

    const threshold = 200.0; // px from the bottom
    final position = notificationsScrollController.position;
    final isNearBottom = position.maxScrollExtent - position.pixels <= threshold;

    if (isNearBottom) {
      page++;
      getNotificationsList();
    }
  }

  @override
  void dispose() {
    notificationsScrollController.dispose();
    super.dispose();
  }
}
