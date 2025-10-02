import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/friends/widget/block_friend_bottom_sheet.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/utils.dart';

void showFriendDetailsBottomSheet({required Friend friend}) {
  showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
    builder: (context) => FriendDetailsBottomSheetContent(friend: friend),
  );
}

class FriendDetailsBottomSheetContent extends StatelessWidget {
  const FriendDetailsBottomSheetContent({
    super.key,
    required this.friend
  });

  final Friend friend;
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            child: Image.asset(
              AppImages.friendsBG,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
          ),
          Column(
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
                      child: Icon(Icons.close, color: AppColors.brightGray.withOpacity(.6),)
                    )
                  ),
                ),
              ),
              buildImageOrPlaceholder(
                imageUrl: friend.photo,
                size: 112
              ),
              const SizedBox(height: 26,),
              Text(friend.name??'', style: dmSansBold(color: Colors.white, fontSize: 20),),
              const SizedBox(height: 8,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(friend.uuid??'', style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14)),
                  const SizedBox(width: 8,),
                  OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        side: BorderSide(color: Colors.white.withOpacity(.2), width: 1),
                      ),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: friend.uuid??""));
                        showSuccessMsg(message: LocaleKeys.copyMessage.tr());
                      },
                      child: Row(
                        children: [
                          SvgPicture.asset(AppImages.copy,),
                        ],
                      )
                  )
                ],
              ),
              const SizedBox(height: 46,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    VeagleSolidButton(
                      onPressed: () {
                        appRouter.maybePop();
                        Future(() {
                          showBlockFriendBottomSheet(friend: friend);
                        });
                      },
                      title: LocaleKeys.block.tr(),
                      backgroundColor: AppColors.onIsland,
                      width: 160,
                      style: dmSansRegular(color: Colors.white, fontSize: 17),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: SvgPicture.asset(AppImages.block2, colorFilter: const ColorFilter.mode(AppColors.deepCarminePink, BlendMode.srcIn), width: 20, height: 20,),
                      ),
                    ),
                    const SizedBox(width: 16,),
                    Expanded(
                      flex: 2,
                      child: VeagleSolidButton(
                        onPressed: () {
                          appRouter.maybePop();
                          appRouter.navigate(NewChatRoute(friendUUID: friend.uuid??''));
                        },
                        title: LocaleKeys.message.tr(),
                        width: double.infinity,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SvgPicture.asset(AppImages.message, colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn), width: 16, height: 16,),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16,),
              SizedBox(height: MediaQuery.of(context).padding.bottom,),
            ],
          ),
        ],
      ),
    );
  }
}
