import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/remote/matches/service/accept_video_share_service.dart';
import 'package:veagle/data/remote/matches/service/get_matches_service.dart';
import 'package:veagle/data/remote/matches/service/get_shared_videos_services.dart';
import 'package:veagle/data/remote/matches/service/reject_video_share_service.dart';
import 'package:veagle/data/remote/matches/service/report_video_service.dart';
import 'package:veagle/data/remote/matches/service/share_video_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';

class MatchesRepository implements IMatchesRepository {
  final GetMatchesService _getMatchesService = GetMatchesService();
  final GetSharedVideosService _getSharedVideosService = GetSharedVideosService();
  final ShareVideoService _shareVideoService = ShareVideoService();
  final AcceptVideoShareService _acceptVideoShareService = AcceptVideoShareService();
  final RejectVideoShareService _rejectVideoShareService = RejectVideoShareService();
  final ReportVideoService _reportVideoService = ReportVideoService();

  @override
  Future<ApiResponse> getMyMatches({required int page,}) {
    return _getMatchesService.getMyMatches(page: page,);
  }

  @override
  Future<ApiResponse> acceptShareVideo({required int matchId}) {
    return _acceptVideoShareService.acceptShareVideo(matchId: matchId);
  }

  @override
  Future<ApiResponse> rejectShareVideo({required int matchId}) {
    return _rejectVideoShareService.rejectShareVideo(matchId: matchId);
  }

  @override
  Future<ApiResponse> shareVideo({required int matchId, required List<String> friendsIds}) {
    return _shareVideoService.shareVideo(matchId: matchId, friendsIds: friendsIds);
  }

  @override
  Future<ApiResponse> getSharedWithMeMatches({required int page}) {
    return _getSharedVideosService.getSharedWithMeMatches(page: page);
  }

  @override
  Future<ApiResponse> getReportReasons() {
    return _reportVideoService.getReportReasons();
  }

  @override
  Future<ApiResponse> reportVideo({required int matchId, required String reason}) {
    return _reportVideoService.reportVideo(matchId: matchId, reason: reason);
  }
}