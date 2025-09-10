import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/main/library/library_viewmodel.dart';
import 'package:veagle/presentation/main/library/state/library_state.dart';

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
      viewModel.getMyMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    LibraryState state = ref.watch(libraryViewModelProvider);
    return ListView.builder(
      itemCount: state.matches.length,
      itemBuilder: (ctx, index) {
        final match = state.matches[index];
        return ListTile(
          title: Text(match.court?.nameEn??''),
          subtitle: Text('Score: ${match.id}'),
        );
      }
    );
  }
}
