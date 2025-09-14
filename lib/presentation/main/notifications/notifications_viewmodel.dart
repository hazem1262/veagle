import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/remote/notifications/i_notifications_repository.dart';
import 'package:veagle/data/remote/notifications/models/notification/notification.dart';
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

  void getNotificationsList() async {
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => notificationsRepository.getNotifications(page: page),
      onSuccess: (response) {
        state = state.copyWith(isLoading: false, notifications: response.data);
      },
      onFailed: (e) {
        state = state.copyWith(isLoading: false);
      });
  }

  void acceptNotification(Notification notification) {
    switch(notification.type) {
      case NotificationAction.friendRequest:
        acceptFriendRequest(notification);
        break;
      case NotificationAction.videoShareRequest:
        acceptVideoShareRequest(notification);
        break;
      default:
        // Handle other notification types if needed
        break;
    }
  }

  void rejectNotification(Notification notification) {
    switch(notification.type) {
      case NotificationAction.friendRequest:
        rejectFriendRequest(notification);
        break;
      case NotificationAction.videoShareRequest:
        rejectVideoShareRequest(notification);
        break;
      default:
        // Handle other notification types if needed
        break;
    }
  }

  void acceptFriendRequest(Notification notification) async {
    state = state.copyWith(
      acceptedRequestsIds: [...state.acceptedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => friendsRepository.acceptFriendRequest(userId: notification.data?[NotificationKeys.senderUuid] ?? ''),
      onSuccess: (response) {
        List<int> updatedAcceptedIds = List.from(state.acceptedRequestsIds)..remove(notification.id);
        List<Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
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

  void rejectFriendRequest(Notification notification) async {
    state = state.copyWith(
      rejectedRequestsIds: [...state.rejectedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => friendsRepository.declineFriendRequest(userId: notification.data?[NotificationKeys.senderUuid] ?? ''),
      onSuccess: (response) {
        List<int> updatedRejectedIds = List.from(state.rejectedRequestsIds)..remove(notification.id);
        List<Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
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

  void acceptVideoShareRequest(Notification notification) async {
    state = state.copyWith(
      acceptedRequestsIds: [...state.acceptedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => matchesRepository.acceptShareVideo(matchId: notification.data?[NotificationKeys.videoRequestId] ?? ''),
      onSuccess: (response) {
        List<int> updatedAcceptedIds = List.from(state.acceptedRequestsIds)..remove(notification.id);
        List<Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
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

  void rejectVideoShareRequest(Notification notification) async {
    state = state.copyWith(
      rejectedRequestsIds: [...state.rejectedRequestsIds, notification.id],
    );
    safeResponse(
      unSafeCall: () => matchesRepository.rejectShareVideo(matchId: notification.data?[NotificationKeys.videoRequestId] ?? ''),
      onSuccess: (response) {
        List<int> updatedRejectedIds = List.from(state.rejectedRequestsIds)..remove(notification.id);
        List<Notification> updatedNotifications = List.from(state.notifications)..removeWhere((n) => n.id == notification.id);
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

  void markNotificationAsRead(Notification notification) async {
    notificationsRepository.markAsRead(notificationId: notification.id.toString());
  }
}
