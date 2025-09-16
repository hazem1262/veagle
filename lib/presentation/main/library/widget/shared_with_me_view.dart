import 'package:flutter/material.dart';
import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/presentation/main/library/widget/shared_with_me_empty_view.dart';
import 'package:veagle/presentation/main/library/widget/shared_with_me_match_card.dart';

class SharedWithMeView extends StatelessWidget {
  const SharedWithMeView({
    super.key,
    required this.isLoading,
    required this.matches,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onRefresh,
    required this.scrollController
  });

  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final List<SharedMatch> matches;
  final Function onRefresh;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: isLoading ? const Center(child: CircularProgressIndicator()) :
        matches.isEmpty ? RefreshIndicator(
          onRefresh: () async {
            await onRefresh();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              child: const Center(child: SharedWithMeEmptyView())
            )
          )
        ) : RefreshIndicator(
          onRefresh: () async {
            onRefresh();
          },
          child: ListView.separated(
              itemCount: matches.length + (hasMore ? 1 : 0),
              controller: scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (ctx, index) {
                if(index == matches.length) {
                  // Load more indicator
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final match = matches[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: SharedWithMeMatchCard(match: match,),
                );
              },
              separatorBuilder: (ctx, index) => const SizedBox(height: 12,)
          ),
        )
    );
  }
}
