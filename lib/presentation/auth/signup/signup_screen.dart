import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' hide TextDirection;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/auth/signup/signup_viewmodel.dart';
import 'package:veagle/presentation/auth/signup/state/signup_state.dart';
import 'package:veagle/utils/const/const.dart';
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
class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  late SignupViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(signupViewModelProvider.notifier);
    viewModel.init();
  }

  @override
  Widget build(BuildContext context) {
    SignupState state = ref.watch(signupViewModelProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.globe,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const VeagleAppBar(),
              const SizedBox(height: 16,),

              Text(LocaleKeys.signUp.tr(), style: dmSansBold(color: Colors.white, fontSize: 32),),
              Text(LocaleKeys.signupWelcomeMessage.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
              const SizedBox(height: 32,),

              Text(LocaleKeys.fullName.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
              const SizedBox(height: 8,),
              VeagleTextField(
                controller: viewModel.nameController,
                hint: LocaleKeys.enterYourName.tr(),
              ),
              const SizedBox(height: 16,),

              Text(LocaleKeys.email.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
              const SizedBox(height: 8,),
              VeagleTextField(
                controller: viewModel.emailController,
                hint: LocaleKeys.enterYourEmail.tr(),
              ),
              const SizedBox(height: 16,),

              Text(LocaleKeys.phoneNumber.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
              const SizedBox(height: 8,),
              VeagleTextField(
                controller: viewModel.phoneController,
                hint: LocaleKeys.enterYourNumber.tr(),
                keyboardType: TextInputType.phone,
                inputFormatters: [ArabicToEnglishNumberFormatter()],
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
              const SizedBox(height: 16,),

              Text(LocaleKeys.confirmPassword.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
              const SizedBox(height: 8,),
              VeagleTextField(
                controller: viewModel.confirmPasswordController,
                hint: LocaleKeys.reEnterPassword.tr(),
                obscureText: !state.showConfirmPassword,
                suffixIcon  : viewModel.confirmPasswordController.text.isNotEmpty ? VeagleTextButton(
                  text: state.showConfirmPassword ? LocaleKeys.hide.tr() : LocaleKeys.show.tr(),
                  onPressed: () {
                    viewModel.toggleConfirmPasswordVisibility();
                  },
                ) : null,
              ),

              const SizedBox(height: 56,),
              SizedBox(
                width: double.infinity,
                child: VeagleSolidButton(
                  title: LocaleKeys.createAccount.tr(),
                  onPressed: viewModel.isValidInputs() ? () {
                    viewModel.signup();
                  } : null,
                  isLoading: state.isLoading,
                ),
              ),
              const SizedBox(height: 16,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(LocaleKeys.alreadyHaveAccount.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
                  const SizedBox(width: 4,),
                  GestureDetector(
                      onTap: () {
                        appRouter.navigate(const LoginRoute());
                      },
                      child: Text(LocaleKeys.signIn.tr(), style: dmSansRegular(color: AppColors.accentPrimary, fontSize: 14),)
                  ),
                ],
              ),
              const SizedBox(height: 24,),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text : "${LocaleKeys.bySigning.tr()} ",
                      style: dmSansRegular(color: AppColors.textTertiary, fontSize: 12),
                    ),

                    TextSpan(
                      text: LocaleKeys.privacyPolicy.tr(),
                      style: dmSansRegular(color: Colors.white, fontSize: 12),
                      recognizer: TapGestureRecognizer()..onTap = () {
                        appRouter.navigate(WebRouteRoute(url: Uri.parse(AppConst.privacyPolicyUrl), title: LocaleKeys.privacyPolicy.tr()));
                      }
                    ),

                    TextSpan(
                      text: ' ${LocaleKeys.and.tr()} ',
                      style: dmSansRegular(color: AppColors.textTertiary, fontSize: 12),
                    ),

                    TextSpan(
                      text: LocaleKeys.termsAndConditions.tr(),
                      style: dmSansRegular(color: Colors.white, fontSize: 12),
                      recognizer: TapGestureRecognizer()..onTap = () {
                        appRouter.navigate(WebRouteRoute(url: Uri.parse(AppConst.termsAndConditionsUrl), title: LocaleKeys.termsAndConditions.tr()));
                      }
                    ),

                    TextSpan(
                      text: " ${LocaleKeys.ofVeagle.tr()}",
                      style: dmSansRegular(color: AppColors.textTertiary, fontSize: 12),
                    ),
                  ]
                ),
              ),
              const SizedBox(height: 16,),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        ),
      ),
    );
  }
}
