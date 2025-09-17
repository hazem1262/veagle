// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AuthScreen]
class AuthRoute extends PageRouteInfo<void> {
  const AuthRoute({List<PageRouteInfo>? children})
      : super(
          AuthRoute.name,
          initialChildren: children,
        );

  static const String name = 'AuthRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AuthScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [MainScreen]
class MainRoute extends PageRouteInfo<MainRouteArgs> {
  MainRoute({
    Key? key,
    int initialRouteIndex = MainPageTabs.library,
    List<PageRouteInfo>? children,
  }) : super(
          MainRoute.name,
          args: MainRouteArgs(
            key: key,
            initialRouteIndex: initialRouteIndex,
          ),
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args =
          data.argsAs<MainRouteArgs>(orElse: () => const MainRouteArgs());
      return MainScreen(
        key: args.key,
        initialRouteIndex: args.initialRouteIndex,
      );
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({
    this.key,
    this.initialRouteIndex = MainPageTabs.library,
  });

  final Key? key;

  final int initialRouteIndex;

  @override
  String toString() {
    return 'MainRouteArgs{key: $key, initialRouteIndex: $initialRouteIndex}';
  }
}

/// generated route for
/// [SignupScreen]
class SignupRoute extends PageRouteInfo<void> {
  const SignupRoute({List<PageRouteInfo>? children})
      : super(
          SignupRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignupRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignupScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [VideoContentScreen]
class VideoContentRoute extends PageRouteInfo<VideoContentRouteArgs> {
  VideoContentRoute({
    Key? key,
    required String videoUrl,
    List<PageRouteInfo>? children,
  }) : super(
          VideoContentRoute.name,
          args: VideoContentRouteArgs(
            key: key,
            videoUrl: videoUrl,
          ),
          initialChildren: children,
        );

  static const String name = 'VideoContentRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VideoContentRouteArgs>();
      return VideoContentScreen(
        key: args.key,
        videoUrl: args.videoUrl,
      );
    },
  );
}

class VideoContentRouteArgs {
  const VideoContentRouteArgs({
    this.key,
    required this.videoUrl,
  });

  final Key? key;

  final String videoUrl;

  @override
  String toString() {
    return 'VideoContentRouteArgs{key: $key, videoUrl: $videoUrl}';
  }
}

/// generated route for
/// [WebPageScreen]
class WebRouteRoute extends PageRouteInfo<WebRouteRouteArgs> {
  WebRouteRoute({
    Key? key,
    required String title,
    required Uri url,
    List<PageRouteInfo>? children,
  }) : super(
          WebRouteRoute.name,
          args: WebRouteRouteArgs(
            key: key,
            title: title,
            url: url,
          ),
          initialChildren: children,
        );

  static const String name = 'WebRouteRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WebRouteRouteArgs>();
      return WebPageScreen(
        key: args.key,
        title: args.title,
        url: args.url,
      );
    },
  );
}

class WebRouteRouteArgs {
  const WebRouteRouteArgs({
    this.key,
    required this.title,
    required this.url,
  });

  final Key? key;

  final String title;

  final Uri url;

  @override
  String toString() {
    return 'WebRouteRouteArgs{key: $key, title: $title, url: $url}';
  }
}
