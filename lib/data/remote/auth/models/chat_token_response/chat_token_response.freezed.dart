// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_token_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChatTokenResponse _$ChatTokenResponseFromJson(Map<String, dynamic> json) {
  return _ChatTokenResponse.fromJson(json);
}

/// @nodoc
mixin _$ChatTokenResponse {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'token')
  ChatToken get chatToken => throw _privateConstructorUsedError;

  /// Serializes this ChatTokenResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatTokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatTokenResponseCopyWith<ChatTokenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatTokenResponseCopyWith<$Res> {
  factory $ChatTokenResponseCopyWith(
    ChatTokenResponse value,
    $Res Function(ChatTokenResponse) then,
  ) = _$ChatTokenResponseCopyWithImpl<$Res, ChatTokenResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'token') ChatToken chatToken,
  });

  $ChatTokenCopyWith<$Res> get chatToken;
}

/// @nodoc
class _$ChatTokenResponseCopyWithImpl<$Res, $Val extends ChatTokenResponse>
    implements $ChatTokenResponseCopyWith<$Res> {
  _$ChatTokenResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatTokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? chatToken = null}) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            chatToken: null == chatToken
                ? _value.chatToken
                : chatToken // ignore: cast_nullable_to_non_nullable
                      as ChatToken,
          )
          as $Val,
    );
  }

  /// Create a copy of ChatTokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChatTokenCopyWith<$Res> get chatToken {
    return $ChatTokenCopyWith<$Res>(_value.chatToken, (value) {
      return _then(_value.copyWith(chatToken: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChatTokenResponseImplCopyWith<$Res>
    implements $ChatTokenResponseCopyWith<$Res> {
  factory _$$ChatTokenResponseImplCopyWith(
    _$ChatTokenResponseImpl value,
    $Res Function(_$ChatTokenResponseImpl) then,
  ) = __$$ChatTokenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'token') ChatToken chatToken,
  });

  @override
  $ChatTokenCopyWith<$Res> get chatToken;
}

/// @nodoc
class __$$ChatTokenResponseImplCopyWithImpl<$Res>
    extends _$ChatTokenResponseCopyWithImpl<$Res, _$ChatTokenResponseImpl>
    implements _$$ChatTokenResponseImplCopyWith<$Res> {
  __$$ChatTokenResponseImplCopyWithImpl(
    _$ChatTokenResponseImpl _value,
    $Res Function(_$ChatTokenResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatTokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? chatToken = null}) {
    return _then(
      _$ChatTokenResponseImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        chatToken: null == chatToken
            ? _value.chatToken
            : chatToken // ignore: cast_nullable_to_non_nullable
                  as ChatToken,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatTokenResponseImpl implements _ChatTokenResponse {
  const _$ChatTokenResponseImpl({
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'token') required this.chatToken,
  });

  factory _$ChatTokenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatTokenResponseImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'token')
  final ChatToken chatToken;

  @override
  String toString() {
    return 'ChatTokenResponse(userId: $userId, chatToken: $chatToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatTokenResponseImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.chatToken, chatToken) ||
                other.chatToken == chatToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, chatToken);

  /// Create a copy of ChatTokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatTokenResponseImplCopyWith<_$ChatTokenResponseImpl> get copyWith =>
      __$$ChatTokenResponseImplCopyWithImpl<_$ChatTokenResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatTokenResponseImplToJson(this);
  }
}

abstract class _ChatTokenResponse implements ChatTokenResponse {
  const factory _ChatTokenResponse({
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'token') required final ChatToken chatToken,
  }) = _$ChatTokenResponseImpl;

  factory _ChatTokenResponse.fromJson(Map<String, dynamic> json) =
      _$ChatTokenResponseImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'token')
  ChatToken get chatToken;

  /// Create a copy of ChatTokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatTokenResponseImplCopyWith<_$ChatTokenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
