import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/matches/models/report_reason/report_reason.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/shared/video_content/state/video_content_state.dart';
import 'package:veagle/presentation/shared/video_content/video_content_viewmodel.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/ui/shared_widgets/bottom_sheet_decorator.dart';

void showReportVideoBottomSheet({required int matchId}) {
  final context = appRouter.navigatorKey.currentContext!;
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * 0.6,
    ),
    builder: (context) => ReportVideoBottomSheetContent(matchId: matchId,),
  );
}

class ReportVideoBottomSheetContent extends ConsumerStatefulWidget {
  const ReportVideoBottomSheetContent({super.key, required this.matchId});
  final int matchId;

  @override
  ConsumerState<ReportVideoBottomSheetContent> createState() => _ReportVideoBottomSheetContentState();
}

class _ReportVideoBottomSheetContentState extends ConsumerState<ReportVideoBottomSheetContent> {
  late VideoContentViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(matchContentViewModelProvider.notifier);
    Future(() {
      viewModel.clearSelectedReason();
      viewModel.getReportReasons();
    });
  }

  @override
  Widget build(BuildContext context) {
    VideoContentState state = ref.watch(matchContentViewModelProvider);
    return Column(
      children: [
        const SizedBox(height: 8,),
        const BottomSheetDecorator(),
        const SizedBox(height: 16,),
        Text(LocaleKeys.selectReportReason.tr(), style: dmSansMedium(color: Colors.white, fontSize: 17),),
        const SizedBox(height: 12,),
        const Divider(color: AppColors.dividerLight,),
        const SizedBox(height: 16,),
        Expanded(
          child: state.reasons.isEmpty ? const Center(child: CircularProgressIndicator()) :
              ListView.separated(
                itemCount: state.reasons.length,
                itemBuilder: (ctx, index) {
                  ReportReason reason = state.reasons[index];
                  bool isSelected = state.selectedReason?.value == reason.value;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.onIsland : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        border: isSelected ? null : Border.all(color: AppColors.onIsland)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Row(
                          children: [
                            Expanded(child: Text(reason.label.toString(), style: dmSansRegular(color: Colors.white, fontSize: 17),)),
                            const SizedBox(width: 12,),
                            Checkbox(
                              value: isSelected,
                              onChanged: (_) {
                                viewModel.selectUnSelectReason(reason);
                              },
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                              activeColor: AppColors.accentPrimary,
                              checkColor: AppColors.textButtonDark,
                              side: const BorderSide(color: AppColors.textTertiary),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (ctx, index) => const SizedBox(height: 12,),
              )
        ),
        const Divider(color: AppColors.dividerLight,),
        const SizedBox(height: 16,),

        Padding(
          padding: const EdgeInsets.all(16.0),
          child: VeagleSolidButton(
            width: double.infinity,
            title: LocaleKeys.reportVideo.tr(),
            onPressed: state.selectedReason == null ? null : () {
              viewModel.reportVideo(matchId: widget.matchId);
            },
            isLoading: state.isReportLoading,
            backgroundColor: AppColors.deepCarminePink,
            disabledBackgroundColor: Colors.white,
            style: dmSansRegular(color: state.selectedReason == null ? AppColors.deepCarminePink : Colors.white, fontSize: 17),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: SvgPicture.asset(AppImages.block2, colorFilter: ColorFilter.mode(state.selectedReason != null ? Colors.white : AppColors.deepCarminePink, BlendMode.srcIn), width: 20, height: 20,),
            ),
          ),
        ),
        const SizedBox(height: 16,),
        SizedBox(height: MediaQuery.of(context).padding.bottom,),
      ],
    );
  }
}
