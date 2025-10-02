import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/friends/friends_viewmodel.dart';
import 'package:veagle/presentation/main/friends/state/friends_state.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';

void showBlockFriendBottomSheet({required Friend friend}) {
  showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
    builder: (context) => BlockFriendBottomSheetContent(friend: friend),
  );
}

class BlockFriendBottomSheetContent extends ConsumerWidget {
  const BlockFriendBottomSheetContent({super.key, required this.friend});
  final Friend friend;

  @override
  Widget build(BuildContext context, ref) {
    FriendsState state = ref.watch(friendsViewModelProvider);
    FriendsViewModel viewModel = ref.read(friendsViewModelProvider.notifier);
    return IntrinsicHeight(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: IconButton(
                    onPressed: () {
                      appRouter.maybePop();
                    },
                    icon: Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                            color: AppColors.charlestonGreen,
                            shape: BoxShape.circle
                        ),
                        child: const Icon(Icons.close, color: Colors.white,)
                    )
                ),
              ),
            ),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(16)
              ),
              child: Center(child: SvgPicture.asset(AppImages.block, colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn), width: 26, height: 26,))
            ),
            const SizedBox(height: 24,),
            Text(LocaleKeys.blockUserConfirmationMsg.tr(), style: dmSansBold(color: Colors.white, fontSize: 20),),
            const SizedBox(height: 8,),
            Text(LocaleKeys.blockUserDescriptionMsg.tr(), style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),),
            const SizedBox(height: 24,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: VeagleSolidButton(
                      onPressed: () {
                        viewModel.sendBlockFriendRequest(friend);
                      },
                      backgroundColor: AppColors.deepCarminePink,
                      title: LocaleKeys.block.tr(),
                      style: dmSansRegular(color: Colors.white, fontSize: 17),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: SvgPicture.asset(AppImages.block, colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn), width: 20, height: 20,),
                      ),
                      isLoading: state.isBlockFriendLoading,
                    ),
                  ),
                  const SizedBox(width: 16,),
                  Expanded(
                    child: VeagleSolidButton(
                      onPressed: () {
                        appRouter.maybePop();
                      },
                      backgroundColor: Colors.white,
                      title: LocaleKeys.cancel.tr(),
                      style: dmSansRegular(color: AppColors.textButtonDark, fontSize: 17),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16,),
            SizedBox(height: MediaQuery.of(context).padding.bottom,),
          ],
        ),
      ),
    );
  }
}
