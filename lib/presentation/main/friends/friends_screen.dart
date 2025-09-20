import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/friends/friends_viewmodel.dart';
import 'package:veagle/presentation/main/friends/state/friends_state.dart';
import 'package:veagle/presentation/main/friends/widget/friend_card.dart';
import 'package:veagle/presentation/main/friends/widget/friend_details_bottom_sheet.dart';
import 'package:veagle/presentation/main/friends/widget/friends_empty_screen.dart';
import 'package:veagle/presentation/main/friends/widget/friends_search_row.dart';
import 'package:veagle/presentation/main/friends/widget/search_friend_card.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class FriendsScreen extends ConsumerStatefulWidget {
  const FriendsScreen({super.key});

  @override
  ConsumerState<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends ConsumerState<FriendsScreen> {
  late FriendsViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(friendsViewModelProvider.notifier);
    Future(() {
      viewModel.init();
      viewModel.getFriendsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    FriendsState state = ref.watch(friendsViewModelProvider);
    return Container(
      color: AppColors.island,
      child: Column(
        children: [
          ColoredBox(
            color: AppColors.globe,
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                Padding(
                  padding: const EdgeInsets.only(top: 24.0, bottom: 16, left: 16, right: 16),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.veagleLogo,
                        colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(LocaleKeys.friends.tr(), style: dmSansBold(color: Colors.white, fontSize: 24),),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          appRouter.navigate(const ChatListRoute());
                        },
                        child: SvgPicture.asset(
                          AppImages.message,
                          colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16,),
                FriendsSearchRow(
                  searchController: viewModel.searchController,
                  isLoading: state.isSearchLoading,
                  onSubmit: () {
                    viewModel.searchFriends();
                  },
                ),
                if(state.searchedFriend == null) const SizedBox(height: 16,),
                if(state.searchedFriend != null) Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SearchFriendCard(
                    friend: state.searchedFriend!,
                    isSentRequestLoading: state.isSentRequestLoading,
                    sentRequest: (friend) {
                      viewModel.sendFriendRequest(friend);
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: state.isLoading ? const Center(child: CircularProgressIndicator()) :
            state.friends.isEmpty ? RefreshIndicator(
              onRefresh: () async {
                viewModel.getFriendsList(isReset: true);
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * .75,
                  child: const FriendsEmptyScreen()
                ),
              ),
            ) :
            RefreshIndicator(
              onRefresh: () async {
                return viewModel.getFriendsList(isReset: true);
              },
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                itemCount: state.friends.length + (state.isLoadingMore ? 1 : 0),
                physics: const AlwaysScrollableScrollPhysics(),
                controller: viewModel.friendsScrollController,
                itemBuilder: (ctx, index) {
                  if(index == state.friends.length) {
                    // Load more indicator
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  final friend = state.friends[index];
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      showFriendDetailsBottomSheet(
                        friend: friend
                      );
                    },
                    child: FriendCard(
                      friend: friend,
                    ),
                  );
                },
                separatorBuilder: (_,__) => const Padding(
                  padding: EdgeInsets.only(left: 56.0),
                  child: Divider(
                    color: AppColors.dividerLight,
                  ),
                ),
              ),
            )
          )
        ],
      ),
    );
  }
}
