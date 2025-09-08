import 'package:freezed_annotation/freezed_annotation.dart';

part 'main_state.freezed.dart';

@freezed
class MainState with _$MainState {
  const factory MainState({
    @Default(MainPageTabs.library) int currentIndex,
  }) = _MainState;
}

abstract class MainPageTabs {
  static const int library = 0;
  static const int friends = 1;
  static const int notifications = 2;
  static const int profile = 3;
}