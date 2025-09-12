import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/notifications/i_notifications_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/notifications/state/notifications_state.dart';

final AutoDisposeStateNotifierProvider<NotificationsViewModel, NotificationsState> notificationsViewModelProvider = StateNotifierProvider.autoDispose<NotificationsViewModel, NotificationsState>((ref) {
  return NotificationsViewModel(
    notificationsRepository: getIt.get()
  );
});

class NotificationsViewModel extends StateNotifier<NotificationsState> with ResponseHandler {
  NotificationsViewModel({required this.notificationsRepository}) : super(const NotificationsState());

  final INotificationsRepository notificationsRepository;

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

}
