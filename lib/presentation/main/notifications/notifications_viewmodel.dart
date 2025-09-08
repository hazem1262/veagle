import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/notifications/state/notifications_state.dart';

final AutoDisposeStateNotifierProvider<NotificationsViewModel, NotificationsState> notificationsViewModelProvider = StateNotifierProvider.autoDispose<NotificationsViewModel, NotificationsState>((ref) {
  return NotificationsViewModel();
});

class NotificationsViewModel extends StateNotifier<NotificationsState> with ResponseHandler {
  NotificationsViewModel() : super(const NotificationsState());

}