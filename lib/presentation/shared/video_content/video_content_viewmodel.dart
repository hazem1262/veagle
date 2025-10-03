import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/remote/matches/models/report_reason/report_reason.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/shared/video_content/state/video_content_state.dart';

final AutoDisposeStateNotifierProvider<VideoContentViewModel, VideoContentState> matchContentViewModelProvider = StateNotifierProvider.autoDispose<VideoContentViewModel, VideoContentState>((ref) {
  return VideoContentViewModel(
      matchesRepository: getIt.get()
  );
});

class VideoContentViewModel extends StateNotifier<VideoContentState> with ResponseHandler {
  VideoContentViewModel({
    required this.matchesRepository
  }) : super(const VideoContentState());

  final IMatchesRepository matchesRepository;

  void getReportReasons() {
    state = state.copyWith(isReportLoading: true);
    safeResponse(
      unSafeCall: () => matchesRepository.getReportReasons(),
      onSuccess: (apiResponse) {
        if(mounted) {
          state = state.copyWith(
              isReportLoading: false,
              reasons: apiResponse.data
          );
        }
      },
        onFailed: (message) {
        if(mounted) {
          state = state.copyWith(isReportLoading: false);
        }
      }
    );
  }

  void clearSelectedReason() {
    state = state.copyWith(selectedReason: null);
  }

  void selectUnSelectReason(ReportReason reason) {
    if(state.selectedReason?.value == reason.value) {
      state = state.copyWith(selectedReason: null);
      return;
    }
    state = state.copyWith(selectedReason: reason);
  }

  void reportVideo({required int matchId}) {
    state = state.copyWith(isReportLoading: true);
    safeResponse(
        unSafeCall: () => matchesRepository.reportVideo(
          matchId: matchId,
          reason: state.selectedReason!.value??''
        ),
        onSuccess: (apiResponse) {
          if(mounted) {
            state = state.copyWith(isReportLoading: false);
            clearSelectedReason();
          }
        },
        onFailed: (message) {
          if(mounted) {
            state = state.copyWith(isReportLoading: false);
          }
        }
    );
  }
}