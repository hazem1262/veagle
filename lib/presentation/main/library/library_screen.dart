import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/library/library_viewmodel.dart';
import 'package:veagle/presentation/main/library/state/library_state.dart';
import 'package:veagle/presentation/main/library/widget/my_matches_view.dart';
import 'package:veagle/presentation/main/library/widget/shared_with_me_view.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/shared_widgets/pill_tabs.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  late LibraryViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(libraryViewModelProvider.notifier);
    Future(() {
      viewModel.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    LibraryState state = ref.watch(libraryViewModelProvider);
    return Stack(
      children: [
        Image.asset(
          AppImages.libraryBg,
          width: MediaQuery.of(context).size.width,
          height: 300,
          fit: BoxFit.cover,
        ),
        Image.asset(
          AppImages.libraryOverlay,
          width: MediaQuery.of(context).size.width,
          height: 300,
          fit: BoxFit.cover,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top),
            Padding(
              padding: const EdgeInsets.only(top: 24.0, bottom: 16),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  SvgPicture.asset(
                    AppImages.veagleLogo,
                    colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 8),
                  SvgPicture.asset(
                    AppImages.veagle,
                    colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
                    height: 12,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(LocaleKeys.bringTheSquad.tr(), style: dmSansBold(color: Colors.white, fontSize: 24),),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(LocaleKeys.addFriendsMsg.tr(), style: dmSansRegular(color: Colors.white, fontSize: 14),),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.globe,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  )
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(LocaleKeys.library.tr(), style: dmSansBold(color: Colors.white, fontSize: 18),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: PillTabs(
                        segments: [
                          LocaleKeys.myMatches.tr(),
                          LocaleKeys.sharedWithMe.tr(),
                        ],
                        onChanged: (segment) {
                          if(segment == LocaleKeys.myMatches.tr()) {
                            viewModel.setCurrentSegment(LocaleKeys.myMatches);
                          } else {
                            viewModel.setCurrentSegment(LocaleKeys.sharedWithMe);
                          }
                        },
                      ),
                    ),
                    state.currentSegment == LocaleKeys.myMatches ? MyMatchesView(
                      isLoading: state.isMyMatchesLoading,
                      isLoadingMore: state.isMyMatchesLoadingMore,
                      hasMore: state.isMyMatchesHasMore,
                      matches: state.matches,
                      scrollController: viewModel.myMatchesScrollController,
                      onRefresh: () {
                        viewModel.getMyMatches(isReset: true);
                      },
                    ) : SharedWithMeView(
                      isLoading: state.isSharedWithMeLoading,
                      isLoadingMore: state.isSharedWithMeLoadingMore,
                      hasMore: state.isSharedWithMeHasMore,
                      matches: state.sharedMatches,
                      scrollController: viewModel.sharedWithMeScrollController,
                      onRefresh: () {
                        viewModel.getSharedWithMe(isReset: true);
                      }
                    )
                  ],
                ),
              )
            )
          ],
        )
      ],
    );
  }
}
