import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_request.freezed.dart';

@freezed
class UpdateProfileRequest with _$UpdateProfileRequest {
  const factory UpdateProfileRequest({
    @Default(null) String? name,
    @Default(null) String? phone,
    @Default(null) String? password,
    @Default(null) String? passwordConfirmation,
    @Default(null) String? profileImagePath,
    @Default(null) String? language,
  }) = _UpdateProfileRequest;
}
