import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/login_request/login_request.dart';
import 'package:veagle/data/remote/auth/models/register_request/register_request.dart';
import 'package:veagle/data/remote/auth/service/login_service.dart';
import 'package:veagle/data/remote/auth/service/profile_service.dart';
import 'package:veagle/data/remote/auth/service/signup_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';

class AuthRepository implements IAuthRepository {
  final LoginService _loginService = LoginService();
  final SignupService _signupService = SignupService();
  final ProfileService _profileService = ProfileService();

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
}