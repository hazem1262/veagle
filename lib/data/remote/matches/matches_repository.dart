import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/remote/matches/service/get_matches_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';

class MatchesRepository implements IMatchesRepository {
  final GetMatchesService _getMatchesService = GetMatchesService();

  @override
  Future<ApiResponse> getMyMatches({required int page, required int limit}) {
    return _getMatchesService.getMyMatches(page: page, limit: limit);
  }
}