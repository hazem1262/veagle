import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/utils.dart';

class FriendCard extends StatelessWidget {
  const FriendCard({
    super.key,
    required this.friend
  });

  final Friend friend;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildImageOrPlaceholder(imageUrl: friend.photo, size: 48),
        const SizedBox(width: 12,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(friend.name??'', style: dmSansRegular(color: Colors.white, fontSize: 17),),
              Text(friend.uuid??'', style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),),
            ],
          ),
        ),
        const SizedBox(width: 12,),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.onIslandHover),
            shape: BoxShape.circle
          ),
          child: Center(
            child: SizedBox(
              width: 16,
              child: Transform.rotate(
                angle: isArabic ? 3.14 : 0,
                child: SvgPicture.asset(AppImages.arrowRight, width: 16, height: 12,)
              )
            ),
          )
        ),
      ],
    );
  }
}
