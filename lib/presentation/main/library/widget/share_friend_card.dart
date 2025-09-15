import 'package:flutter/material.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class ShareFriendCard extends StatelessWidget {
  const ShareFriendCard({
    super.key,
    required this.friend,
    required this.isSelected,
    required this.onChanged
  });

  final Friend friend;
  final bool isSelected;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildImageOrPlaceholder(imageUrl: friend.photo, size: 48),
        const SizedBox(width: 12,),
        Expanded(
          child: Text(friend.name??'', style: dmSansRegular(color: Colors.white, fontSize: 17),)
        ),
        const SizedBox(width: 12,),
        Checkbox(
          value: isSelected,
          onChanged: onChanged,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          activeColor: AppColors.accentPrimary,
          checkColor: AppColors.textButtonDark,
          side: const BorderSide(color: AppColors.textTertiary),
        )
      ],
    );
  }
}
