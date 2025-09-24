import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_token.freezed.dart';
part 'chat_token.g.dart';

@freezed
class ChatToken with _$ChatToken {
  const factory ChatToken({
    @JsonKey(name: 'token') required String token,
    @JsonKey(name: 'expires_at') required num expiresAt,
    @JsonKey(name: 'expires_at_formatted') required String expiresAtFormatted,
  }) = _ChatToken;

  factory ChatToken.fromJson(Map<String, dynamic> json) =>
      _$ChatTokenFromJson(json);
}
