import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_check_button.dart';
import 'package:veagle/utils/ui/shared_widgets/bottom_sheet_decorator.dart';

Future<void> showSelectImageOptionsSheet({
  required Function onCameraSelected,
  required Function onGallerySelected
}) {
  return showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    builder: (context) => CameraOptionsBottomSheet(
      onCameraSelected: onCameraSelected,
      onGallerySelected: onGallerySelected,
    ),
  );
}

class CameraOptionsBottomSheet extends StatelessWidget {
  const CameraOptionsBottomSheet({
    super.key,
    required this.onCameraSelected,
    required this.onGallerySelected
  });
  final Function onCameraSelected;
  final Function onGallerySelected;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Column(
        children: [
          const SizedBox(height: 8,),
          const BottomSheetDecorator(),
          const SizedBox(height: 16,),
          Text(LocaleKeys.selectOption.tr(), style: dmSansMedium(color: Colors.white, fontSize: 17),),
          const SizedBox(height: 12,),
          const Divider(color: AppColors.dividerLight,),
          const SizedBox(height: 16,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                VeagleCheckButton(
                  title: LocaleKeys.camera.tr(),
                  onPressed: () {
                    appRouter.maybePop();
                    onCameraSelected();
                  },
                  isSelected: false,
                ),
                const SizedBox(height: 8,),
                VeagleCheckButton(
                  title: LocaleKeys.gallery.tr(),
                  onPressed: () {
                    appRouter.maybePop();
                    onGallerySelected();
                  },
                  isSelected: false,
                ),
                const SizedBox(height: 40,),
                SizedBox(height: MediaQuery.of(context).padding.bottom,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
