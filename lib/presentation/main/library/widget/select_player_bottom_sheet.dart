import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/friends/widget/friends_empty_screen.dart';
import 'package:veagle/presentation/main/library/library_viewmodel.dart';
import 'package:veagle/presentation/main/library/state/library_state.dart';
import 'package:veagle/presentation/main/library/widget/share_friend_card.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/ui/shared_widgets/bottom_sheet_decorator.dart';

void showSelectFriendsBottomSheet({required int matchId}) {
  showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => SelectFriendsBottomSheetContent(matchId: matchId,),
  );
}
class SelectFriendsBottomSheetContent extends ConsumerStatefulWidget {
  const SelectFriendsBottomSheetContent({required this.matchId, super.key});
  final int matchId;
  @override
  ConsumerState<SelectFriendsBottomSheetContent> createState() => _SelectFriendsBottomSheetContentState();
}

class _SelectFriendsBottomSheetContentState extends ConsumerState<SelectFriendsBottomSheetContent> {
  late LibraryViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(libraryViewModelProvider.notifier);
    Future(() {
      viewModel.clearSelectedFriends();
      viewModel.getMyFriends();
    });
  }

  @override
  Widget build(BuildContext context) {
    LibraryState state = ref.watch(libraryViewModelProvider);
    return Column(
      children: [
        const SizedBox(height: 8,),
        const BottomSheetDecorator(),
        const SizedBox(height: 16,),
        Text(LocaleKeys.selectPlayers.tr(), style: dmSansMedium(color: Colors.white, fontSize: 17),),
        const SizedBox(height: 12,),
        const Divider(color: AppColors.dividerLight,),
        const SizedBox(height: 16,),
        Expanded(
          child: state.isMyFriendsLoading ?  const Center(child: CircularProgressIndicator()) :
          state.myFriends.isEmpty ? RefreshIndicator(
              onRefresh: () async {
                viewModel.getMyFriends(isReset: true);
              },
              child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SizedBox(
                      height: MediaQuery.of(context).size.height / 2,
                      child: const Center(child: FriendsEmptyScreen())
                  )
              )
          ) : RefreshIndicator(
            onRefresh: () async {
              viewModel.getMyFriends(isReset: true);
            },
            child: ListView.separated(
              itemCount: state.myFriends.length + (state.isMyFriendsHasMore ? 1 : 0),
              physics: const AlwaysScrollableScrollPhysics(),
              controller: viewModel.myFriendsScrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (ctx, index) {
                if(index == state.myFriends.length) {
                  // Load more indicator
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final Friend friend = state.myFriends[index];
                return ShareFriendCard(
                  friend: friend,
                  isSelected: state.selectedMyFriends.contains(friend),
                  onChanged: (_) {
                    viewModel.selectUnSelectFriend(friend: friend);
                  },
                );
              },
              separatorBuilder: (ctx, index) => const SizedBox(height: 12,),
            ),
          )
        ),
        const Divider(color: AppColors.dividerLight,),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: VeagleSolidButton(
            onPressed: state.selectedMyFriends.isNotEmpty ? () {
              viewModel.shareVideoWithFriends(
                matchId: widget.matchId,
                ctx: context
              );
            } : null,
            title: LocaleKeys.share.tr(),
            width: double.infinity,
            suffixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: SvgPicture.asset(AppImages.share, colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn), width: 16, height: 16,),
            ),
            isLoading: state.isShareWithFriendsLoading,
          ),
        ),
        const SizedBox(height: 16,),
        SizedBox(height: MediaQuery.of(context).padding.bottom,),
      ],
    );
  }
}
