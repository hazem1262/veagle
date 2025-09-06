import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/main/main_viewmodel.dart';

@RoutePage()
class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  late MainViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(mainViewModelProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Text("Home screen"),
    );
  }
}
