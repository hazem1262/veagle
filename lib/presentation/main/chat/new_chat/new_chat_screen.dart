import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:veagle/utils/chat/get_stream_sdk.dart';

import 'new_chat_viewmodel.dart';

@RoutePage()
class NewChatScreen extends ConsumerStatefulWidget {
  const NewChatScreen({
    super.key,
    required this.friendUUID
  });
  final String friendUUID;

  @override
  ConsumerState<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends ConsumerState<NewChatScreen> {

  late NewChatViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(newChatViewModelProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: openDirectMessageChannel(widget.friendUUID),
      builder: (context, snapshot) {
        final channel = snapshot.data;
        if(snapshot.hasData) {
          return StreamChatConfiguration(
            data: StreamChatConfigurationData(),
            child: StreamChat(
              client: chatClient,
              child: StreamChannel(
                channel: channel!,
                child: Scaffold(
                  appBar: const StreamChannelHeader(),
                  body:StreamChannel(
                      channel: channel,
                      child: const StreamMessageListView()
                  ),
                  bottomNavigationBar: const SafeArea(
                    child: StreamMessageInput(),
                  ),
                ),
              ),
            ),
          );
        } else {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      }
    );
  }
}
/// Open (or create) a distinct 1:1 messaging channel with `friendId`.
Future<Channel> openDirectMessageChannel(
    String friendId,
  ) async {
  try {
    final me = chatClient.state.currentUser?.id;
    if (me == null) {
      throw StateError('No connected user. Call client.connectUser(...) first.');
    }
    debugPrint('Opening channel with $friendId');
    // Distinct 1:1 channel: no explicit id + members => Stream dedupes by members.
    final channel = chatClient.channel(
      'messaging',
      extraData: {
        'members': [me, friendId],
      },
    );

    // `watch()` will create (if absent) and start streaming events.
    await channel.watch();
    return channel;
  } catch(e,s) {
    debugPrint('Error opening channel with $friendId: $e\n$s');
    rethrow;
  }
}
