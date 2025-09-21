// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$NewChatState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isError => throw _privateConstructorUsedError;

  /// Create a copy of NewChatState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NewChatStateCopyWith<NewChatState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewChatStateCopyWith<$Res> {
  factory $NewChatStateCopyWith(
    NewChatState value,
    $Res Function(NewChatState) then,
  ) = _$NewChatStateCopyWithImpl<$Res, NewChatState>;
  @useResult
  $Res call({bool isLoading, bool isError});
}

/// @nodoc
class _$NewChatStateCopyWithImpl<$Res, $Val extends NewChatState>
    implements $NewChatStateCopyWith<$Res> {
  _$NewChatStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NewChatState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isLoading = null, Object? isError = null}) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isError: null == isError
                ? _value.isError
                : isError // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NewChatStateImplCopyWith<$Res>
    implements $NewChatStateCopyWith<$Res> {
  factory _$$NewChatStateImplCopyWith(
    _$NewChatStateImpl value,
    $Res Function(_$NewChatStateImpl) then,
  ) = __$$NewChatStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, bool isError});
}

/// @nodoc
class __$$NewChatStateImplCopyWithImpl<$Res>
    extends _$NewChatStateCopyWithImpl<$Res, _$NewChatStateImpl>
    implements _$$NewChatStateImplCopyWith<$Res> {
  __$$NewChatStateImplCopyWithImpl(
    _$NewChatStateImpl _value,
    $Res Function(_$NewChatStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NewChatState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? isLoading = null, Object? isError = null}) {
    return _then(
      _$NewChatStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isError: null == isError
            ? _value.isError
            : isError // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$NewChatStateImpl implements _NewChatState {
  const _$NewChatStateImpl({this.isLoading = false, this.isError = false});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isError;

  @override
  String toString() {
    return 'NewChatState(isLoading: $isLoading, isError: $isError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewChatStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError);

  /// Create a copy of NewChatState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NewChatStateImplCopyWith<_$NewChatStateImpl> get copyWith =>
      __$$NewChatStateImplCopyWithImpl<_$NewChatStateImpl>(this, _$identity);
}

abstract class _NewChatState implements NewChatState {
  const factory _NewChatState({final bool isLoading, final bool isError}) =
      _$NewChatStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isError;

  /// Create a copy of NewChatState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NewChatStateImplCopyWith<_$NewChatStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
