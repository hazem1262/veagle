import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/auth/auth/auth_viewmodel.dart';
import 'package:veagle/presentation/auth/auth/state/auth_state.dart';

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
      body: Container(
        color: Colors.amber,
        child: Center(
          child: Text(LocaleKeys.onboardingMsg.tr()),
        ),
      ),
    );
  }
}
