import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/library/state/library_state.dart';

final AutoDisposeStateNotifierProvider<LibraryViewModel, LibraryState> libraryViewModelProvider = StateNotifierProvider.autoDispose<LibraryViewModel, LibraryState>((ref) {
  return LibraryViewModel();
});

class LibraryViewModel extends StateNotifier<LibraryState> with ResponseHandler {
  LibraryViewModel() : super(const LibraryState());
}