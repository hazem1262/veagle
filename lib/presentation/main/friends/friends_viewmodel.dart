import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/friends/state/friends_state.dart';

final AutoDisposeStateNotifierProvider<FriendsViewModel, FriendsState> friendsViewModelProvider = StateNotifierProvider.autoDispose<FriendsViewModel, FriendsState>((ref) {
  return FriendsViewModel();
});

class FriendsViewModel extends StateNotifier<FriendsState> with ResponseHandler {
  FriendsViewModel() : super(const FriendsState());
}