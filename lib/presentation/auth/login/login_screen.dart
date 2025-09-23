import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart' hide TextDirection;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/auth/login/login_viewmodel.dart';
import 'package:veagle/presentation/auth/login/state/login_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/arabic_to_english_Nnumber_formatter.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/ui/components/veagle_text_button.dart';
import 'package:veagle/utils/ui/components/veagle_text_field.dart';
import 'package:veagle/utils/ui/components/veagle_app_bar.dart';
import 'package:veagle/utils/ui/shared_widgets/phone_suffix.dart';
import 'package:veagle/utils/utils.dart';

@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late LoginViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(loginViewModelProvider.notifier);
    viewModel.init();
  }

  @override
  Widget build(BuildContext context) {
    LoginState state = ref.watch(loginViewModelProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.globe,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VeagleAppBar(),
            const SizedBox(height: 16,),

            Text(LocaleKeys.login.tr(), style: dmSansBold(color: Colors.white, fontSize: 32),),
            Text(LocaleKeys.loginWelcomeMessage.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
            const SizedBox(height: 32,),

            Text(LocaleKeys.phoneNumber.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
            const SizedBox(height: 8,),
            VeagleTextField(
              controller: viewModel.phoneController,
              hint: LocaleKeys.enterYourNumber.tr(),
              inputFormatters: [ArabicToEnglishNumberFormatter()],
              keyboardType: TextInputType.phone,
              prefixIcon: isArabic ? null : const PhoneSuffix(),
              suffixIcon: isArabic ? const Directionality(
                textDirection: TextDirection.ltr,
                child: PhoneSuffix()
              ) : null,
            ),
            const SizedBox(height: 16,),

            Text(LocaleKeys.password.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
            const SizedBox(height: 8,),
            VeagleTextField(
              controller: viewModel.passwordController,
              hint: LocaleKeys.enterPassword.tr(),
              obscureText: !state.showPassword,
              suffixIcon: viewModel.passwordController.text.isNotEmpty ? VeagleTextButton(
                text: state.showPassword ? LocaleKeys.hide.tr() : LocaleKeys.show.tr(),
                onPressed: () {
                  viewModel.togglePasswordVisibility();
                },
              ) : null,
            ),

            const SizedBox(height: 24,),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {
                  appRouter.navigate(const ForgotPasswordRoute());
                },
                child: Text(LocaleKeys.forgotPassword.tr(), style: dmSansRegular(color: AppColors.accentPrimary, fontSize: 14),)
              ),
            ),
            const SizedBox(height: 24,),
            SizedBox(
              width: double.infinity,
              child: VeagleSolidButton(
                title: LocaleKeys.login.tr(),
                onPressed: viewModel.isValidInputs() ? () {
                  viewModel.login();
                } : null,
                isLoading: state.isLoading,
              ),
            ),
            const SizedBox(height: 16,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(LocaleKeys.doNotHaveAnAccount.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
                const SizedBox(width: 4,),
                GestureDetector(
                  onTap: () {
                    appRouter.navigate(const SignupRoute());
                  },
                  child: Text(LocaleKeys.signUp.tr(), style: dmSansRegular(color: AppColors.accentPrimary, fontSize: 14),)
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
