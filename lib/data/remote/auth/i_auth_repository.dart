import 'package:veagle/data/remote/auth/models/login_request/login_request.dart';
import 'package:veagle/data/remote/auth/models/register_request/register_request.dart';
import 'package:veagle/data/remote/auth/models/update_profile_request/update_profile_request.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';

abstract class IAuthRepository {
  Future<ApiResponse> login({required LoginRequest request,});
  Future<ApiResponse> forgotPassword({required String email,});
  Future<ApiResponse> register({required RegisterRequest request,});
  Future<ApiResponse> getProfile();
  Future<ApiResponse> updateProfile({required UpdateProfileRequest request,});
  Future<ApiResponse> logout();
  Future<ApiResponse> deleteAccount();
  Future<ApiResponse> deleteProfilePicture();
  Future<ApiResponse> updateFCMToken();
  Future<ApiResponse> getChatToken({forceRefresh = false});
  Future<ApiResponse> updateDeviceLanguage({required String lang});
}