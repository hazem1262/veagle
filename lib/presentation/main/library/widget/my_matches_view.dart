import 'package:flutter/material.dart';
import 'package:veagle/presentation/main/library/widget/match_card.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:veagle/presentation/main/library/widget/my_matches_empty_view.dart';

class MyMatchesView extends StatelessWidget {
  const MyMatchesView({
    super.key,
    required this.isLoading,
    required this.matches,
    required this.onRefresh,
    required this.scrollController,
    required this.isLoadingMore,
    required this.hasMore,
  });

  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final List<Match> matches;
  final Function onRefresh;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: isLoading ? const Center(child: CircularProgressIndicator()) :
        matches.isEmpty ? RefreshIndicator(
          onRefresh: () async {
            onRefresh();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              width: double.infinity,
              child: const MyMatchesEmptyView()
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
              padding: const EdgeInsets.only(bottom: 16),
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
                  child: MatchCard(match: match,),
                );
              },
              separatorBuilder: (ctx, index) => const SizedBox(height: 12,)
          ),
        )
    );
  }
}
