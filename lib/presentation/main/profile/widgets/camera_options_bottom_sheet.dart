import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/shared_widgets/bottom_sheet_decorator.dart';

Future<void> showSelectImageOptionsSheet({
  required Function onCameraSelected,
  required Function onGallerySelected,
  Function? onDeleteCurrentPhoto
}) {
  return showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    builder: (context) => CameraOptionsBottomSheet(
      onCameraSelected: onCameraSelected,
      onGallerySelected: onGallerySelected,
      onDeleteCurrentPhoto: onDeleteCurrentPhoto
    ),
  );
}

class CameraOptionsBottomSheet extends StatelessWidget {
  const CameraOptionsBottomSheet({
    super.key,
    required this.onCameraSelected,
    required this.onGallerySelected,
    this.onDeleteCurrentPhoto
  });
  final Function onCameraSelected;
  final Function onGallerySelected;
  final Function? onDeleteCurrentPhoto;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Column(
        children: [
          const SizedBox(height: 8,),
          const BottomSheetDecorator(),
          const SizedBox(height: 16,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                TextButton(
                  onPressed: () {
                    appRouter.maybePop();
                    onGallerySelected();
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.image, color: Colors.white,),
                      const SizedBox(width: 8,),
                      Text(LocaleKeys.gallery.tr(), style: dmSansRegular(color: Colors.white, fontSize: 17),)
                    ],
                  )
                ),
                TextButton(
                    onPressed: () {
                      appRouter.maybePop();
                      onCameraSelected();
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.camera_alt_outlined, color: Colors.white),
                        const SizedBox(width: 8,),
                        Text(LocaleKeys.camera.tr(), style: dmSansRegular(color: Colors.white, fontSize: 17),)
                      ],
                    )
                ),
                if(onDeleteCurrentPhoto != null) TextButton(
                    onPressed: () {
                      appRouter.maybePop();
                      onDeleteCurrentPhoto!();
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.delete_outline, color: Colors.redAccent,),
                        const SizedBox(width: 8,),
                        Text(LocaleKeys.removePhoto.tr(), style: dmSansRegular(color: Colors.redAccent, fontSize: 17),)
                      ],
                    )
                ),
                const SizedBox(height: 24,),
                SizedBox(height: MediaQuery.of(context).padding.bottom,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
