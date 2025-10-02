// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FriendsState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;
  List<Friend> get friends => throw _privateConstructorUsedError;
  bool get isSearchLoading => throw _privateConstructorUsedError;
  Friend? get searchedFriend => throw _privateConstructorUsedError;
  bool get isSentRequestLoading => throw _privateConstructorUsedError;
  bool get isBlockFriendLoading => throw _privateConstructorUsedError;

  /// Create a copy of FriendsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FriendsStateCopyWith<FriendsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FriendsStateCopyWith<$Res> {
  factory $FriendsStateCopyWith(
    FriendsState value,
    $Res Function(FriendsState) then,
  ) = _$FriendsStateCopyWithImpl<$Res, FriendsState>;
  @useResult
  $Res call({
    bool isLoading,
    bool isLoadingMore,
    bool hasMore,
    List<Friend> friends,
    bool isSearchLoading,
    Friend? searchedFriend,
    bool isSentRequestLoading,
    bool isBlockFriendLoading,
  });

  $FriendCopyWith<$Res>? get searchedFriend;
}

/// @nodoc
class _$FriendsStateCopyWithImpl<$Res, $Val extends FriendsState>
    implements $FriendsStateCopyWith<$Res> {
  _$FriendsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FriendsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasMore = null,
    Object? friends = null,
    Object? isSearchLoading = null,
    Object? searchedFriend = freezed,
    Object? isSentRequestLoading = null,
    Object? isBlockFriendLoading = null,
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
            friends: null == friends
                ? _value.friends
                : friends // ignore: cast_nullable_to_non_nullable
                      as List<Friend>,
            isSearchLoading: null == isSearchLoading
                ? _value.isSearchLoading
                : isSearchLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            searchedFriend: freezed == searchedFriend
                ? _value.searchedFriend
                : searchedFriend // ignore: cast_nullable_to_non_nullable
                      as Friend?,
            isSentRequestLoading: null == isSentRequestLoading
                ? _value.isSentRequestLoading
                : isSentRequestLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBlockFriendLoading: null == isBlockFriendLoading
                ? _value.isBlockFriendLoading
                : isBlockFriendLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of FriendsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FriendCopyWith<$Res>? get searchedFriend {
    if (_value.searchedFriend == null) {
      return null;
    }

    return $FriendCopyWith<$Res>(_value.searchedFriend!, (value) {
      return _then(_value.copyWith(searchedFriend: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FriendsStateImplCopyWith<$Res>
    implements $FriendsStateCopyWith<$Res> {
  factory _$$FriendsStateImplCopyWith(
    _$FriendsStateImpl value,
    $Res Function(_$FriendsStateImpl) then,
  ) = __$$FriendsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    bool isLoadingMore,
    bool hasMore,
    List<Friend> friends,
    bool isSearchLoading,
    Friend? searchedFriend,
    bool isSentRequestLoading,
    bool isBlockFriendLoading,
  });

  @override
  $FriendCopyWith<$Res>? get searchedFriend;
}

/// @nodoc
class __$$FriendsStateImplCopyWithImpl<$Res>
    extends _$FriendsStateCopyWithImpl<$Res, _$FriendsStateImpl>
    implements _$$FriendsStateImplCopyWith<$Res> {
  __$$FriendsStateImplCopyWithImpl(
    _$FriendsStateImpl _value,
    $Res Function(_$FriendsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FriendsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasMore = null,
    Object? friends = null,
    Object? isSearchLoading = null,
    Object? searchedFriend = freezed,
    Object? isSentRequestLoading = null,
    Object? isBlockFriendLoading = null,
  }) {
    return _then(
      _$FriendsStateImpl(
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
        friends: null == friends
            ? _value._friends
            : friends // ignore: cast_nullable_to_non_nullable
                  as List<Friend>,
        isSearchLoading: null == isSearchLoading
            ? _value.isSearchLoading
            : isSearchLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        searchedFriend: freezed == searchedFriend
            ? _value.searchedFriend
            : searchedFriend // ignore: cast_nullable_to_non_nullable
                  as Friend?,
        isSentRequestLoading: null == isSentRequestLoading
            ? _value.isSentRequestLoading
            : isSentRequestLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBlockFriendLoading: null == isBlockFriendLoading
            ? _value.isBlockFriendLoading
            : isBlockFriendLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$FriendsStateImpl implements _FriendsState {
  const _$FriendsStateImpl({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = false,
    final List<Friend> friends = const [],
    this.isSearchLoading = false,
    this.searchedFriend = null,
    this.isSentRequestLoading = false,
    this.isBlockFriendLoading = false,
  }) : _friends = friends;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  @JsonKey()
  final bool hasMore;
  final List<Friend> _friends;
  @override
  @JsonKey()
  List<Friend> get friends {
    if (_friends is EqualUnmodifiableListView) return _friends;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_friends);
  }

  @override
  @JsonKey()
  final bool isSearchLoading;
  @override
  @JsonKey()
  final Friend? searchedFriend;
  @override
  @JsonKey()
  final bool isSentRequestLoading;
  @override
  @JsonKey()
  final bool isBlockFriendLoading;

  @override
  String toString() {
    return 'FriendsState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasMore: $hasMore, friends: $friends, isSearchLoading: $isSearchLoading, searchedFriend: $searchedFriend, isSentRequestLoading: $isSentRequestLoading, isBlockFriendLoading: $isBlockFriendLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FriendsStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            const DeepCollectionEquality().equals(other._friends, _friends) &&
            (identical(other.isSearchLoading, isSearchLoading) ||
                other.isSearchLoading == isSearchLoading) &&
            (identical(other.searchedFriend, searchedFriend) ||
                other.searchedFriend == searchedFriend) &&
            (identical(other.isSentRequestLoading, isSentRequestLoading) ||
                other.isSentRequestLoading == isSentRequestLoading) &&
            (identical(other.isBlockFriendLoading, isBlockFriendLoading) ||
                other.isBlockFriendLoading == isBlockFriendLoading));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    isLoadingMore,
    hasMore,
    const DeepCollectionEquality().hash(_friends),
    isSearchLoading,
    searchedFriend,
    isSentRequestLoading,
    isBlockFriendLoading,
  );

  /// Create a copy of FriendsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FriendsStateImplCopyWith<_$FriendsStateImpl> get copyWith =>
      __$$FriendsStateImplCopyWithImpl<_$FriendsStateImpl>(this, _$identity);
}

abstract class _FriendsState implements FriendsState {
  const factory _FriendsState({
    final bool isLoading,
    final bool isLoadingMore,
    final bool hasMore,
    final List<Friend> friends,
    final bool isSearchLoading,
    final Friend? searchedFriend,
    final bool isSentRequestLoading,
    final bool isBlockFriendLoading,
  }) = _$FriendsStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get hasMore;
  @override
  List<Friend> get friends;
  @override
  bool get isSearchLoading;
  @override
  Friend? get searchedFriend;
  @override
  bool get isSentRequestLoading;
  @override
  bool get isBlockFriendLoading;

  /// Create a copy of FriendsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FriendsStateImplCopyWith<_$FriendsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
