// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_by.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SharedBy _$SharedByFromJson(Map<String, dynamic> json) {
  return _SharedBy.fromJson(json);
}

/// @nodoc
mixin _$SharedBy {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'uuid')
  String? get uuid => throw _privateConstructorUsedError;
  @JsonKey(name: 'photo')
  String? get photo => throw _privateConstructorUsedError;

  /// Serializes this SharedBy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SharedBy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SharedByCopyWith<SharedBy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SharedByCopyWith<$Res> {
  factory $SharedByCopyWith(SharedBy value, $Res Function(SharedBy) then) =
      _$SharedByCopyWithImpl<$Res, SharedBy>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'uuid') String? uuid,
    @JsonKey(name: 'photo') String? photo,
  });
}

/// @nodoc
class _$SharedByCopyWithImpl<$Res, $Val extends SharedBy>
    implements $SharedByCopyWith<$Res> {
  _$SharedByCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SharedBy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? uuid = freezed,
    Object? photo = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            uuid: freezed == uuid
                ? _value.uuid
                : uuid // ignore: cast_nullable_to_non_nullable
                      as String?,
            photo: freezed == photo
                ? _value.photo
                : photo // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SharedByImplCopyWith<$Res>
    implements $SharedByCopyWith<$Res> {
  factory _$$SharedByImplCopyWith(
    _$SharedByImpl value,
    $Res Function(_$SharedByImpl) then,
  ) = __$$SharedByImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'uuid') String? uuid,
    @JsonKey(name: 'photo') String? photo,
  });
}

/// @nodoc
class __$$SharedByImplCopyWithImpl<$Res>
    extends _$SharedByCopyWithImpl<$Res, _$SharedByImpl>
    implements _$$SharedByImplCopyWith<$Res> {
  __$$SharedByImplCopyWithImpl(
    _$SharedByImpl _value,
    $Res Function(_$SharedByImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SharedBy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? uuid = freezed,
    Object? photo = freezed,
  }) {
    return _then(
      _$SharedByImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        uuid: freezed == uuid
            ? _value.uuid
            : uuid // ignore: cast_nullable_to_non_nullable
                  as String?,
        photo: freezed == photo
            ? _value.photo
            : photo // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SharedByImpl implements _SharedBy {
  const _$SharedByImpl({
    required this.id,
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'uuid') this.uuid,
    @JsonKey(name: 'photo') this.photo,
  });

  factory _$SharedByImpl.fromJson(Map<String, dynamic> json) =>
      _$$SharedByImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'uuid')
  final String? uuid;
  @override
  @JsonKey(name: 'photo')
  final String? photo;

  @override
  String toString() {
    return 'SharedBy(id: $id, name: $name, uuid: $uuid, photo: $photo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SharedByImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.uuid, uuid) || other.uuid == uuid) &&
            (identical(other.photo, photo) || other.photo == photo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, uuid, photo);

  /// Create a copy of SharedBy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SharedByImplCopyWith<_$SharedByImpl> get copyWith =>
      __$$SharedByImplCopyWithImpl<_$SharedByImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SharedByImplToJson(this);
  }
}

abstract class _SharedBy implements SharedBy {
  const factory _SharedBy({
    required final int id,
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'uuid') final String? uuid,
    @JsonKey(name: 'photo') final String? photo,
  }) = _$SharedByImpl;

  factory _SharedBy.fromJson(Map<String, dynamic> json) =
      _$SharedByImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'uuid')
  String? get uuid;
  @override
  @JsonKey(name: 'photo')
  String? get photo;

  /// Create a copy of SharedBy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SharedByImplCopyWith<_$SharedByImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
