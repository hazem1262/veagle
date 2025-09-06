import 'package:flutter/cupertino.dart';
import 'package:veagle/data/utils/api_error/api_error.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/utils/utils.dart';

mixin ResponseHandler {
  safeResponse({
    required ApiResponseCallBack unSafeCall,
    Function(ApiResponse)? onSuccess,
    Function(Object e)? onFailed,
    bool showErrorToast = true,
    bool skipAuthorization = false
  }) async {
    try {
      final asyncResponse = unSafeCall();
      final response = await asyncResponse;
      onSuccess?.call(response);
    } catch (e, s) {
      debugPrint('ResponseHandler Error: $e, $s');
      if(e is ApiError && e.errors?.keys.isNotEmpty == true) {
        if(showErrorToast) {
          final errorMessageKey = e.errors?.keys.first;
          showErrorMsg(e.errors?[errorMessageKey].first);
        }
      }
      onFailed?.call(e);
    }
  }
}

typedef ApiResponseCallBack = Future<ApiResponse> Function();