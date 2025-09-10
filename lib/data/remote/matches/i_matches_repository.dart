import 'package:veagle/data/utils/api_response/api_response.dart';

abstract class IMatchesRepository {
  Future<ApiResponse> getMyMatches({required int page, required int limit,});
}