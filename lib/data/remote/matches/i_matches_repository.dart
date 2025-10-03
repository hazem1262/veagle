import 'package:veagle/data/utils/api_response/api_response.dart';

abstract class IMatchesRepository {
  Future<ApiResponse> getMyMatches({required int page,});
  Future<ApiResponse> getSharedWithMeMatches({required int page,});

  Future<ApiResponse> shareVideo({
    required int matchId,
    required List<String> friendsIds,
  });

  Future<ApiResponse> acceptShareVideo({
    required int matchId,
  });

  Future<ApiResponse> rejectShareVideo({
    required int matchId,
  });

  Future<ApiResponse> reportVideo({
    required int matchId,
    required String reason,
  });

  Future<ApiResponse> getReportReasons();
}