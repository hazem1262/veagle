import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart' show StreamChat, StreamChannelListView, Filter, StreamChannelListController, StreamChatTheme, StreamChatThemeData, StreamChannelListHeader;
import 'package:veagle/presentation/main/chat/list/chat_list_viewmodel.dart';
import 'package:veagle/utils/chat/get_stream_sdk.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/ui/components/veagle_app_bar.dart';

@RoutePage()
class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen> {
  late StreamChannelListController controller;
  late ChatListViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(chatListViewModelProvider.notifier);
    final client = chatClient;
    controller = StreamChannelListController(
      client: client,
      filter: Filter.and([
        Filter.equal('type', 'messaging'),
        Filter.in_('members', [client.state.currentUser!.id]),
      ]),
      limit: 20,
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamChat(
      client: chatClient,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: AppColors.globe,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const VeagleAppBar(),
              Expanded(
                child: StreamChannelListView(
                  controller: controller,
                  onChannelTap: (channel) async {
                    final chatMembers = channel.state?.members.where((member) => member.userId != chatClient.state.currentUser!.id).toList();
                    if(chatMembers?.isNotEmpty == true) {
                      appRouter.navigate(NewChatRoute(friendUUID: chatMembers?.first.user?.id??''));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
