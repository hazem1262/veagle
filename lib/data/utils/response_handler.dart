import 'package:flutter/cupertino.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/utils/api_error/api_error.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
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
      if (e is ApiError && e.code == 401 && !skipAuthorization) {
        logoutUser();
        debugPrint('Unauthorized - handle logout');
      }
      if(e is ApiError && e.errors?.keys.isNotEmpty == true) {
        if(showErrorToast) {
          final errorMessageKey = e.errors?.keys.first;
          showErrorMsg(e.errors?[errorMessageKey].first);
        }
      } else if(e is ApiError && e.message != null) {
        if(showErrorToast) {
          showErrorMsg(e.message!);
        }
      }

      onFailed?.call(e);
    }
  }

  void logoutUser() {
    final SharedPrefsManager sharedPrefsManager = getIt.get<SharedPrefsManager>();
    sharedPrefsManager.clear();
    appRouter.replace(const AuthRoute());
  }
}

typedef ApiResponseCallBack = Future<ApiResponse> Function();