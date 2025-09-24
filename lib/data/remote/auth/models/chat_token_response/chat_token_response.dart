import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/auth/models/chat_token/chat_token.dart';

part 'chat_token_response.freezed.dart';
part 'chat_token_response.g.dart';

@freezed
class ChatTokenResponse with _$ChatTokenResponse {
  const factory ChatTokenResponse({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'token') required ChatToken chatToken,
  }) = _ChatTokenResponse;

  factory ChatTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatTokenResponseFromJson(json);
}
