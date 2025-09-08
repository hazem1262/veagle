import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/utils/network_manager.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/friends/friends_screen.dart';
import 'package:veagle/presentation/main/library/library_screen.dart';
import 'package:veagle/presentation/main/main_viewmodel.dart';
import 'package:veagle/presentation/main/notifications/notifications_screen.dart';
import 'package:veagle/presentation/main/profile/profile_screen.dart';
import 'package:veagle/presentation/main/state/main_state.dart';
import 'package:veagle/utils/const/images.dart';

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
    MainState state = ref.watch(mainViewModelProvider);
    return Scaffold(
      body: IndexedStack(
        index: state.currentIndex,
        children: const [
          LibraryScreen(),
          FriendsScreen(),
          NotificationsScreen(),
          ProfileScreen()
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        currentIndex: state.currentIndex,
        onTap: (index) {
          viewModel.onTabChanged(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppImages.library),
            label: LocaleKeys.library.tr()
          ),
          BottomNavigationBarItem(
              icon: SvgPicture.asset(AppImages.friends),
              label: LocaleKeys.friends.tr()
          ),
          BottomNavigationBarItem(
              icon: SvgPicture.asset(AppImages.notifications),
              label: LocaleKeys.notifications.tr()
          ),
          BottomNavigationBarItem(
              icon: SvgPicture.asset(AppImages.profile),
              label: LocaleKeys.profile.tr()
          )
        ],
      ),
    );
  }
}
