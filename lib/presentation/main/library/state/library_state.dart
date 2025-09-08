import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_state.freezed.dart';

@freezed
class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default(false) bool isLoading,
  }) = _LibraryState;
}
