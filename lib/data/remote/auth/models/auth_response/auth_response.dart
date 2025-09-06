import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/auth/models/user/user.dart';

part 'auth_response.freezed.dart';
part 'auth_response.g.dart';

@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    @JsonKey(name: 'token') required String token,
    @JsonKey(name: 'player') required User user,

}) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
