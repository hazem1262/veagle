import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/auth/auth/auth_viewmodel.dart';
import 'package:veagle/presentation/auth/auth/state/auth_state.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/ui/components/veagle_outlined_button.dart';

@RoutePage()
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  late AuthViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(authViewModelProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    AuthState state = ref.watch(authViewModelProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // make AppBar transparent
        elevation: 0,
      ),
      body: Stack(
        children: [
          Image.asset(
            AppImages.authBg,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            fit: BoxFit.cover,
          ),
          Image.asset(
            AppImages.authOverlay,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            fit: BoxFit.cover,
          ),
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: MediaQuery.of(context).padding.top),
                  const SizedBox(height: 22),
                  SvgPicture.asset(AppImages.veagleLogo),
                  Text(
                    LocaleKeys.veagle.tr().toUpperCase(),
                    style: financierMedium(color: Colors.white, fontSize: 34),
                  ),
                  const Expanded(child: SizedBox()),
                  Text(
                      LocaleKeys.onboardingMsg.tr().toUpperCase(),
                    style: coolveticaCondRegular(color: Colors.white, fontSize: 46,),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        child: VeagleOutlinedButton(
                          child: Text(LocaleKeys.login.tr(),),
                          onPressed: () {
                            appRouter.navigate(const LoginRoute());
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                          child: VeagleSolidButton(
                            title: LocaleKeys.signUp.tr(),
                            onPressed: () {
                              appRouter.navigate(const SignupRoute());
                            },
                          )
                      ),
                    ],
                  ),
                  const SizedBox(height: 50,),
                  SizedBox(height:  MediaQuery.of(context).padding.bottom,)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
