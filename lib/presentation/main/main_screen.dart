import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/friends/friends_screen.dart';
import 'package:veagle/presentation/main/library/library_screen.dart';
import 'package:veagle/presentation/main/main_viewmodel.dart';
import 'package:veagle/presentation/main/notifications/notifications_screen.dart';
import 'package:veagle/presentation/main/profile/profile_screen.dart';
import 'package:veagle/presentation/main/state/main_state.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/notifications/local_notifications.dart';
import 'package:veagle/utils/notifications/push_notifications.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

@RoutePage()
class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({
    super.key,
    this.initialRouteIndex = MainPageTabs.library,
  });
  final int initialRouteIndex;

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  late MainViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(mainViewModelProvider.notifier);
    Future(() {
      viewModel.init();
      viewModel.onTabChanged(widget.initialRouteIndex);
    });
    Future.delayed(const Duration(seconds: 1), () {
      checkIfAppWasOpenedFromNotification();
      checkIfAppWasOpenedFromLocalNotification();
    });
  }

  @override
  Widget build(BuildContext context) {
    MainState state = ref.watch(mainViewModelProvider);
    return Scaffold(
      body: PageView(
        controller: viewModel.pagerController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          LibraryScreen(key: UniqueKey(),),
          const FriendsScreen(),
          const NotificationsScreen(),
          const ProfileScreen()
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColors.dividerLight, // your divider color
              width: .5,                 // thickness of the line
            ),
          ),
        ),
        child: BottomNavigationBar(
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
              activeIcon: SvgPicture.asset(AppImages.library, colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),),
              label: LocaleKeys.library.tr()
            ),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(AppImages.friends),
                activeIcon: SvgPicture.asset(AppImages.friends, colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),),
                label: LocaleKeys.friends.tr()
            ),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(AppImages.notifications),
                activeIcon: SvgPicture.asset(AppImages.notifications, colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),),
                label: LocaleKeys.notifications.tr()
            ),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(AppImages.profile),
                activeIcon: SvgPicture.asset(AppImages.profile, colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),),
                label: LocaleKeys.profile.tr()
            )
          ],
          selectedItemColor: AppColors.accentPrimary,
          unselectedItemColor: AppColors.textSecondary,
          selectedLabelStyle: dmSansRegular(color: AppColors.accentPrimary, fontSize: 10),
          unselectedLabelStyle: dmSansRegular(color: AppColors.textSecondary, fontSize: 10),
          backgroundColor: AppColors.globe,
        ),
      ),
    );
  }
}
