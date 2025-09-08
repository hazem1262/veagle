import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/auth/models/user/user.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(false) bool isLoading,
    @Default(null) User? user,
  }) = _ProfileState;
}
