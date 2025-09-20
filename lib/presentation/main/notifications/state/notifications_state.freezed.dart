// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$NotificationsState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;
  List<Notification> get notifications => throw _privateConstructorUsedError;
  List<int> get acceptedRequestsIds => throw _privateConstructorUsedError;
  List<int> get rejectedRequestsIds => throw _privateConstructorUsedError;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationsStateCopyWith<NotificationsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationsStateCopyWith<$Res> {
  factory $NotificationsStateCopyWith(
    NotificationsState value,
    $Res Function(NotificationsState) then,
  ) = _$NotificationsStateCopyWithImpl<$Res, NotificationsState>;
  @useResult
  $Res call({
    bool isLoading,
    bool isLoadingMore,
    bool hasMore,
    List<Notification> notifications,
    List<int> acceptedRequestsIds,
    List<int> rejectedRequestsIds,
  });
}

/// @nodoc
class _$NotificationsStateCopyWithImpl<$Res, $Val extends NotificationsState>
    implements $NotificationsStateCopyWith<$Res> {
  _$NotificationsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasMore = null,
    Object? notifications = null,
    Object? acceptedRequestsIds = null,
    Object? rejectedRequestsIds = null,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isLoadingMore: null == isLoadingMore
                ? _value.isLoadingMore
                : isLoadingMore // ignore: cast_nullable_to_non_nullable
                      as bool,
            hasMore: null == hasMore
                ? _value.hasMore
                : hasMore // ignore: cast_nullable_to_non_nullable
                      as bool,
            notifications: null == notifications
                ? _value.notifications
                : notifications // ignore: cast_nullable_to_non_nullable
                      as List<Notification>,
            acceptedRequestsIds: null == acceptedRequestsIds
                ? _value.acceptedRequestsIds
                : acceptedRequestsIds // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            rejectedRequestsIds: null == rejectedRequestsIds
                ? _value.rejectedRequestsIds
                : rejectedRequestsIds // ignore: cast_nullable_to_non_nullable
                      as List<int>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationsStateImplCopyWith<$Res>
    implements $NotificationsStateCopyWith<$Res> {
  factory _$$NotificationsStateImplCopyWith(
    _$NotificationsStateImpl value,
    $Res Function(_$NotificationsStateImpl) then,
  ) = __$$NotificationsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    bool isLoadingMore,
    bool hasMore,
    List<Notification> notifications,
    List<int> acceptedRequestsIds,
    List<int> rejectedRequestsIds,
  });
}

/// @nodoc
class __$$NotificationsStateImplCopyWithImpl<$Res>
    extends _$NotificationsStateCopyWithImpl<$Res, _$NotificationsStateImpl>
    implements _$$NotificationsStateImplCopyWith<$Res> {
  __$$NotificationsStateImplCopyWithImpl(
    _$NotificationsStateImpl _value,
    $Res Function(_$NotificationsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasMore = null,
    Object? notifications = null,
    Object? acceptedRequestsIds = null,
    Object? rejectedRequestsIds = null,
  }) {
    return _then(
      _$NotificationsStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isLoadingMore: null == isLoadingMore
            ? _value.isLoadingMore
            : isLoadingMore // ignore: cast_nullable_to_non_nullable
                  as bool,
        hasMore: null == hasMore
            ? _value.hasMore
            : hasMore // ignore: cast_nullable_to_non_nullable
                  as bool,
        notifications: null == notifications
            ? _value._notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as List<Notification>,
        acceptedRequestsIds: null == acceptedRequestsIds
            ? _value._acceptedRequestsIds
            : acceptedRequestsIds // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        rejectedRequestsIds: null == rejectedRequestsIds
            ? _value._rejectedRequestsIds
            : rejectedRequestsIds // ignore: cast_nullable_to_non_nullable
                  as List<int>,
      ),
    );
  }
}

/// @nodoc

class _$NotificationsStateImpl implements _NotificationsState {
  const _$NotificationsStateImpl({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = false,
    final List<Notification> notifications = const [],
    final List<int> acceptedRequestsIds = const [],
    final List<int> rejectedRequestsIds = const [],
  }) : _notifications = notifications,
       _acceptedRequestsIds = acceptedRequestsIds,
       _rejectedRequestsIds = rejectedRequestsIds;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  @JsonKey()
  final bool hasMore;
  final List<Notification> _notifications;
  @override
  @JsonKey()
  List<Notification> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
  }

  final List<int> _acceptedRequestsIds;
  @override
  @JsonKey()
  List<int> get acceptedRequestsIds {
    if (_acceptedRequestsIds is EqualUnmodifiableListView)
      return _acceptedRequestsIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_acceptedRequestsIds);
  }

  final List<int> _rejectedRequestsIds;
  @override
  @JsonKey()
  List<int> get rejectedRequestsIds {
    if (_rejectedRequestsIds is EqualUnmodifiableListView)
      return _rejectedRequestsIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rejectedRequestsIds);
  }

  @override
  String toString() {
    return 'NotificationsState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasMore: $hasMore, notifications: $notifications, acceptedRequestsIds: $acceptedRequestsIds, rejectedRequestsIds: $rejectedRequestsIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationsStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            const DeepCollectionEquality().equals(
              other._notifications,
              _notifications,
            ) &&
            const DeepCollectionEquality().equals(
              other._acceptedRequestsIds,
              _acceptedRequestsIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._rejectedRequestsIds,
              _rejectedRequestsIds,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    isLoadingMore,
    hasMore,
    const DeepCollectionEquality().hash(_notifications),
    const DeepCollectionEquality().hash(_acceptedRequestsIds),
    const DeepCollectionEquality().hash(_rejectedRequestsIds),
  );

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationsStateImplCopyWith<_$NotificationsStateImpl> get copyWith =>
      __$$NotificationsStateImplCopyWithImpl<_$NotificationsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _NotificationsState implements NotificationsState {
  const factory _NotificationsState({
    final bool isLoading,
    final bool isLoadingMore,
    final bool hasMore,
    final List<Notification> notifications,
    final List<int> acceptedRequestsIds,
    final List<int> rejectedRequestsIds,
  }) = _$NotificationsStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get hasMore;
  @override
  List<Notification> get notifications;
  @override
  List<int> get acceptedRequestsIds;
  @override
  List<int> get rejectedRequestsIds;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationsStateImplCopyWith<_$NotificationsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
