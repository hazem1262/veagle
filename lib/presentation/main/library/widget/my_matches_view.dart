import 'package:flutter/material.dart';
import 'package:veagle/presentation/main/library/widget/match_card.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:veagle/presentation/main/library/widget/my_matches_empty_view.dart';

class MyMatchesView extends StatelessWidget {
  const MyMatchesView({
    super.key,
    required this.isLoading,
    required this.matches,
  });
  final bool isLoading;
  final List<Match> matches;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: isLoading ? const Center(child: CircularProgressIndicator()) :
        matches.isEmpty ? const MyMatchesEmptyView() : ListView.separated(
            itemCount: matches.length,
            padding: const EdgeInsets.only(bottom: 16),
            itemBuilder: (ctx, index) {
              final match = matches[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: MatchCard(match: match,),
              );
            },
            separatorBuilder: (ctx, index) => const SizedBox(height: 12,)
        )
    );
  }
}
