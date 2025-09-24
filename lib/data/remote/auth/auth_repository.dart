import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/login_request/login_request.dart';
import 'package:veagle/data/remote/auth/models/register_request/register_request.dart';
import 'package:veagle/data/remote/auth/models/update_profile_request/update_profile_request.dart';
import 'package:veagle/data/remote/auth/service/delete_account_service.dart';
import 'package:veagle/data/remote/auth/service/delete_profile_picture_service.dart';
import 'package:veagle/data/remote/auth/service/forgot_password_service.dart';
import 'package:veagle/data/remote/auth/service/get_chat_token_service.dart';
import 'package:veagle/data/remote/auth/service/login_service.dart';
import 'package:veagle/data/remote/auth/service/logout_service.dart';
import 'package:veagle/data/remote/auth/service/profile_service.dart';
import 'package:veagle/data/remote/auth/service/signup_service.dart';
import 'package:veagle/data/remote/auth/service/update_language_service.dart';
import 'package:veagle/data/remote/auth/service/update_notifications_token_service.dart';
import 'package:veagle/data/remote/auth/service/update_profile_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/di/service_locator.dart';

import 'models/chat_token_response/chat_token_response.dart';

class AuthRepository implements IAuthRepository {
  final LoginService _loginService = LoginService();
  final SignupService _signupService = SignupService();
  final ProfileService _profileService = ProfileService();
  final UpdateProfileService _updateProfileService = UpdateProfileService();
  final LogoutService _logoutService = LogoutService();
  final DeleteAccountService _deleteAccountService = DeleteAccountService();
  final UpdateNotificationsTokenService _updateNotificationsTokenService = UpdateNotificationsTokenService();
  final UpdateLanguageService _updateLanguageService = UpdateLanguageService();
  final ForgotPasswordService _forgotPasswordService = ForgotPasswordService();
  final DeleteProfilePictureService _deleteProfilePictureService = DeleteProfilePictureService();
  final GetChatTokenService _getChatTokenService = GetChatTokenService();
  final SharedPrefsManager sharedPrefsManager = getIt.get<SharedPrefsManager>();

  @override
  Future<ApiResponse> login({required LoginRequest request}) {
    return _loginService.login(loginRequest: request);
  }

  @override
  Future<ApiResponse> register({required RegisterRequest request}) {
    return _signupService.signup(signupRequest: request);
  }

  @override
  Future<ApiResponse> getProfile() {
    return _profileService.getProfile();
  }

  @override
  Future<ApiResponse> updateProfile({required UpdateProfileRequest request}) {
    return _updateProfileService.updateProfile(request: request);
  }

  @override
  Future<ApiResponse> deleteAccount() {
    return _deleteAccountService.deleteAccount();
  }

  @override
  Future<ApiResponse> logout() {
    return _logoutService.logout();
  }

  @override
  Future<ApiResponse> updateFCMToken() {
    return _updateNotificationsTokenService.updateToken();
  }

  @override
  Future<ApiResponse> updateDeviceLanguage({required String lang}) {
    return _updateLanguageService.updateLanguage(lang: lang);
  }

  @override
  Future<ApiResponse> forgotPassword({required String email}) {
    return _forgotPasswordService.forgotPassword(email: email);
  }

  @override
  Future<ApiResponse> deleteProfilePicture() {
    return _deleteProfilePictureService.deleteProfilePicture();
  }

  @override
  Future<ApiResponse> getChatToken({forceRefresh = false}) async {
    ChatTokenResponse? chatTokenResponse = await sharedPrefsManager.getChatToken();
    if(chatTokenResponse != null && !forceRefresh) {
      return ApiResponse(data: chatTokenResponse);
    }
    final response = await _getChatTokenService.getChatToken();
    if(response.data != null && response.data is ChatTokenResponse) {
      await sharedPrefsManager.setChatToken(response.data);
    }
    return response;
  }
}