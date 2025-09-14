import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/presentation/auth/splash/splash_viewmodel.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';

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
            const SizedBox(height: 16,),
            SvgPicture.asset(AppImages.veagle)
          ],
        ),
      ),
    );
  }
}
