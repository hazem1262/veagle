import 'package:flutter/material.dart';
import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/presentation/main/library/widget/shared_with_me_empty_view.dart';
import 'package:veagle/presentation/main/library/widget/shared_with_me_match_card.dart';

class SharedWithMeView extends StatelessWidget {
  const SharedWithMeView({
    super.key,
    required this.isLoading,
    required this.matches
  });

  final bool isLoading;
  final List<SharedMatch> matches;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: isLoading ? const Center(child: CircularProgressIndicator()) :
        matches.isEmpty ? const Center(child: SharedWithMeEmptyView()) : ListView.separated(
            itemCount: matches.length,
            padding: EdgeInsets.zero,
            itemBuilder: (ctx, index) {
              final match = matches[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SharedWithMeMatchCard(match: match,),
              );
            },
            separatorBuilder: (ctx, index) => const SizedBox(height: 12,)
        )
    );
  }
}
