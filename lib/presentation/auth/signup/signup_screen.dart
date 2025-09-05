import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/auth/signup/signup_viewmodel.dart';
import 'package:veagle/presentation/auth/signup/state/signup_state.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    SignupState state = ref.watch(signupViewModelProvider);

    return Scaffold(
      body: Center(child: Text("Signup Screen")),
    );
  }
}
