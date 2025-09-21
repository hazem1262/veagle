import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/auth/forgot_password/forgot_password_viewmodel.dart';
import 'package:veagle/presentation/auth/forgot_password/state/forgot_password_state.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_app_bar.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/ui/components/veagle_text_field.dart';

@RoutePage()
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  late ForgotPasswordViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(forgotPasswordViewModelProvider.notifier);
    viewModel.init();
  }

  @override
  Widget build(BuildContext context) {
    ForgotPasswordState state = ref.watch(forgotPasswordViewModelProvider);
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
            Text(LocaleKeys.forgotPassword.tr(), style: dmSansBold(color: Colors.white, fontSize: 32),),
            Text(LocaleKeys.forgotPasswordMsg.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
            const SizedBox(height: 32,),

            Text(LocaleKeys.emailAddress.tr(), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 14),),
            const SizedBox(height: 8,),
            VeagleTextField(
              controller: viewModel.emailController,
              hint: LocaleKeys.enterEmail.tr(),
            ),

            const SizedBox(height: 56,),
            SizedBox(
              width: double.infinity,
              child: VeagleSolidButton(
                title: LocaleKeys.reset.tr(),
                onPressed: viewModel.isValidInputs() ? () {
                  viewModel.forgotPassword();
                } : null,
                isLoading: state.isLoading,
              ),
            ),
            const SizedBox(height: 16,),
          ],
        ),
      ),
    );
  }
}
