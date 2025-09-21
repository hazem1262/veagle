import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_token.freezed.dart';
part 'chat_token.g.dart';

@freezed
class ChatToken with _$ChatToken {
  const factory ChatToken({
    @JsonKey(name: 'token') required String token,
    @JsonKey(name: 'user_id') required String userId,
  }) = _ChatToken;

  factory ChatToken.fromJson(Map<String, dynamic> json) =>
      _$ChatTokenFromJson(json);
}
