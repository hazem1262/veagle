import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/library/state/library_state.dart';

final AutoDisposeStateNotifierProvider<LibraryViewModel, LibraryState> libraryViewModelProvider = StateNotifierProvider.autoDispose<LibraryViewModel, LibraryState>((ref) {
  return LibraryViewModel(
    matchesRepository: getIt.get(),
  );
});

class LibraryViewModel extends StateNotifier<LibraryState> with ResponseHandler {
  LibraryViewModel({
    required this.matchesRepository,
  }) : super(const LibraryState());

  final IMatchesRepository matchesRepository;
  int page = 1;
  int limit = 10;

  void getMyMatches({isReset = false}) {
    if(isReset) {
      page = 1;
    }
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => matchesRepository.getMyMatches(limit: limit, page: page),
      onSuccess: (apiResponse) {
        state = state.copyWith(isLoading: false, matches: apiResponse.data);
      },
      onFailed: (error) {
        state = state.copyWith(isLoading: false);
      }
    );
  }

  void getSharedWithMe({isReset = false}) {

  }

  void setCurrentSegment(String segment) {
    if(state.currentSegment == segment) return;
    state = state.copyWith(currentSegment: segment);
    if(segment == LocaleKeys.myMatches) {
      getMyMatches(isReset: true);
    } else {
      getSharedWithMe();
    }
  }
}