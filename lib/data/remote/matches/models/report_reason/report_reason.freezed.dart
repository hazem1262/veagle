// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_reason.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReportReason _$ReportReasonFromJson(Map<String, dynamic> json) {
  return _ReportReason.fromJson(json);
}

/// @nodoc
mixin _$ReportReason {
  String? get value => throw _privateConstructorUsedError;
  String? get label => throw _privateConstructorUsedError;

  /// Serializes this ReportReason to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportReason
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportReasonCopyWith<ReportReason> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportReasonCopyWith<$Res> {
  factory $ReportReasonCopyWith(
    ReportReason value,
    $Res Function(ReportReason) then,
  ) = _$ReportReasonCopyWithImpl<$Res, ReportReason>;
  @useResult
  $Res call({String? value, String? label});
}

/// @nodoc
class _$ReportReasonCopyWithImpl<$Res, $Val extends ReportReason>
    implements $ReportReasonCopyWith<$Res> {
  _$ReportReasonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportReason
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = freezed, Object? label = freezed}) {
    return _then(
      _value.copyWith(
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String?,
            label: freezed == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReportReasonImplCopyWith<$Res>
    implements $ReportReasonCopyWith<$Res> {
  factory _$$ReportReasonImplCopyWith(
    _$ReportReasonImpl value,
    $Res Function(_$ReportReasonImpl) then,
  ) = __$$ReportReasonImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? value, String? label});
}

/// @nodoc
class __$$ReportReasonImplCopyWithImpl<$Res>
    extends _$ReportReasonCopyWithImpl<$Res, _$ReportReasonImpl>
    implements _$$ReportReasonImplCopyWith<$Res> {
  __$$ReportReasonImplCopyWithImpl(
    _$ReportReasonImpl _value,
    $Res Function(_$ReportReasonImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReportReason
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = freezed, Object? label = freezed}) {
    return _then(
      _$ReportReasonImpl(
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String?,
        label: freezed == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportReasonImpl implements _ReportReason {
  const _$ReportReasonImpl({this.value, this.label});

  factory _$ReportReasonImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportReasonImplFromJson(json);

  @override
  final String? value;
  @override
  final String? label;

  @override
  String toString() {
    return 'ReportReason(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportReasonImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  /// Create a copy of ReportReason
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportReasonImplCopyWith<_$ReportReasonImpl> get copyWith =>
      __$$ReportReasonImplCopyWithImpl<_$ReportReasonImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportReasonImplToJson(this);
  }
}

abstract class _ReportReason implements ReportReason {
  const factory _ReportReason({final String? value, final String? label}) =
      _$ReportReasonImpl;

  factory _ReportReason.fromJson(Map<String, dynamic> json) =
      _$ReportReasonImpl.fromJson;

  @override
  String? get value;
  @override
  String? get label;

  /// Create a copy of ReportReason
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportReasonImplCopyWith<_$ReportReasonImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
