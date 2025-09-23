import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/ui/components/veagle_text_field.dart';

class FriendsSearchRow extends StatelessWidget {
  const FriendsSearchRow({
    super.key,
    required this.searchController,
    required this.onSubmit,
    required this.isLoading,
  });

  final TextEditingController searchController;
  final Function onSubmit;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 16),
        Expanded(child: VeagleTextField(
          fillColor: AppColors.island,
          hint: LocaleKeys.searchFriendHint.tr(),
          height: 48,
          controller: searchController,
          onSubmit: (_) {
            onSubmit();
          },
          maxLines: 1,
          suffixIcon: searchController.text.isNotEmpty ? IconButton(
            icon: const Icon(Icons.clear, color: Colors.white,),
            onPressed: () {
              searchController.clear();
            },
          ) : null,
        )),
        const SizedBox(width: 12),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            if(!isLoading) {
              onSubmit();
            }
          },
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.buttonDisabled,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: isLoading ? const CircularProgressIndicator() : SvgPicture.asset(
                AppImages.search2,
                colorFilter: const ColorFilter.mode(AppColors.iconsTertiary, BlendMode.srcIn),
                width: 16,
                height: 16,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
