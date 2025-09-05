import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/main.dart';
import 'package:veagle/presentation/auth/login/login_viewmodel.dart';
import 'package:veagle/presentation/auth/login/state/login_state.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/shared_widgets/veagle_app_bar.dart';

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
            const SizedBox(height: 4,),
            Text(LocaleKeys.loginWelcomeMessage.tr(), style: dmSansRegular(color: AppColors.textsecondary, fontSize: 14),),
          ],
        ),
      ),
    );
  }
}
