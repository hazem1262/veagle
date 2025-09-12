import 'package:flutter/material.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';

class SearchFriendCard extends StatelessWidget {
  const SearchFriendCard({
    super.key,
    required this.friend,
    required this.isSentRequestLoading,
    required this.sentRequest
  });

  final Friend friend;
  final bool isSentRequestLoading;
  final Function(Friend) sentRequest;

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
        VeagleSolidButton(
          title: friend.statusTranslation??"",
          backgroundColor: AppColors.accentPrimary,
          onPressed: friend.status == notConnectedStatus ? () {
            sentRequest(friend);
          } : null,
          isLoading: isSentRequestLoading,
        )
      ],
    );
  }
}


const String notConnectedStatus = 'not_connected';