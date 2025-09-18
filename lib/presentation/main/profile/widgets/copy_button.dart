import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/auth/models/user/user.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/utils.dart';

class CopyButton extends StatelessWidget {
  const CopyButton({
    super.key,
    required this.player
  });
  final User player;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
            child: Text(
              player.uuid ?? '',
              style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
        ),
        const SizedBox(width: 8,),
        OutlinedButton(
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              side: BorderSide(color: Colors.white.withOpacity(.2), width: 1),
            ),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: player.uuid));
              showSuccessMsg(message: LocaleKeys.copyMessage.tr());
            },
            child: Row(
              children: [
                SvgPicture.asset(AppImages.copy,),
                const SizedBox(width: 4,),
                Text(
                  LocaleKeys.copy.tr(),
                  style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),
                )
              ],
            )
        )
      ],
    );
  }
}
