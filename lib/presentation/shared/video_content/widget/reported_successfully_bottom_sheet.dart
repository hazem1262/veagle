import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/const/images.dart' show AppImages;
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:gif/gif.dart';
import 'package:veagle/utils/theme/app_theme.dart';

void showReportedSuccessfullyBottomSheet() {
  showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
    builder: (context) => const ReportedSuccessfullyBottomSheetContent(),
  );
}

class ReportedSuccessfullyBottomSheetContent extends StatefulWidget {
  const ReportedSuccessfullyBottomSheetContent({super.key});

  @override
  State<ReportedSuccessfullyBottomSheetContent> createState() => _ReportedSuccessfullyBottomSheetContentState();
}

class _ReportedSuccessfullyBottomSheetContentState extends State<ReportedSuccessfullyBottomSheetContent> with TickerProviderStateMixin {
  late final GifController controller;


  @override
  void initState() {
    super.initState();
    controller = GifController(vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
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
            Gif(
              controller: controller,
              width: 120,
              height: 120,
              autostart: Autostart.loop,
              placeholder: (context) =>
              const Center(child: CircularProgressIndicator()),
              image: const AssetImage(AppImages.doneGif),
            ),
            const SizedBox(height: 12,),
            Text(LocaleKeys.thankYou.tr(), style: dmSansBold(color: Colors.white, fontSize: 20),),
            const SizedBox(height: 8,),
            Text(LocaleKeys.reportHeader.tr(), style: dmSansMedium(color: AppColors.textSecondary, fontSize: 17),),
            const SizedBox(height: 8,),
            Text(LocaleKeys.reportMsg.tr(), style: dmSansMedium(color: AppColors.textTertiary, fontSize: 14),),
            const SizedBox(height: 16,),
            SizedBox(height: MediaQuery.of(context).padding.bottom,),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }


}
