import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:veagle/generated/locale_keys.g.dart';
part 'library_state.freezed.dart';

@freezed
class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default(false) bool isLoading,
    @Default([]) List<Match> matches,
    @Default(LocaleKeys.myMatches) String currentSegment,
  }) = _LibraryState;
}
