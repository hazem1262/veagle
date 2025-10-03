import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:veagle/presentation/auth/auth/auth_screen.dart';
import 'package:veagle/presentation/auth/forgot_password/forgot_password_screen.dart';
import 'package:veagle/presentation/auth/login/login_screen.dart';
import 'package:veagle/presentation/auth/signup/signup_screen.dart';
import 'package:veagle/presentation/auth/splash/splash_screen.dart';
import 'package:veagle/presentation/main/chat/list/chat_list_screen.dart';
import 'package:veagle/presentation/main/chat/new_chat/new_chat_screen.dart';
import 'package:veagle/presentation/main/main_screen.dart';
import 'package:veagle/presentation/main/state/main_state.dart';
import 'package:veagle/presentation/shared/video_content/video_content_args/video_content_args.dart';
import 'package:veagle/presentation/shared/video_content/video_content_screen.dart';
import 'package:veagle/presentation/shared/web_page/web_page_screen.dart';

part 'app_router.gr.dart';

final appRouter = AppRouter();

@AutoRouterConfig(
  replaceInRouteName: 'Screen|Page,Route',
  // Shorten auto-generated route names from e.g. BookListPageRoute to BookListRoute using the replaceInRouteName argument.
)
class AppRouter extends RootStackRouter {

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: AuthRoute.page,),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: SignupRoute.page),
    AutoRoute(page: MainRoute.page),
    AutoRoute(page: WebRouteRoute.page),
    AutoRoute(page: VideoContentRoute.page),
    AutoRoute(page: ChatListRoute.page),
    AutoRoute(page: NewChatRoute.page),
    AutoRoute(page: ForgotPasswordRoute.page),
  ];
}