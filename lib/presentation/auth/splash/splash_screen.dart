import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/auth/auth/auth_screen.dart';
import 'package:veagle/presentation/auth/splash/splash_viewmodel.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

@RoutePage()
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  late SplashViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(authViewModelProvider.notifier);
    Future(() {
      viewModel.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.globe,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppImages.veagleLogo,
              colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
              width: 64,
              height: 64,
            ),
            Text(LocaleKeys.veagle.tr().toUpperCase(), style: financierMedium(color: Colors.white, fontSize: 42),)
          ],
        ),
      ),
    );
  }
}
