import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/main/profile/profile_viewmodel.dart';
import 'package:veagle/presentation/main/profile/state/profile_state.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late ProfileViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(profileViewModelProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    ProfileState state = ref.watch(profileViewModelProvider);
    return Container(color: Colors.amber,);
  }
}
