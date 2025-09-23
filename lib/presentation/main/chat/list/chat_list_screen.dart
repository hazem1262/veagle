import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart' show StreamChat, StreamChannelListView, Filter, StreamChannelListController, StreamChatTheme, StreamChatThemeData, StreamChannelListHeader, StreamColorTheme, StreamChatConfiguration, StreamChatConfigurationData;
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/chat/list/chat_list_viewmodel.dart';
import 'package:veagle/presentation/main/chat/list/state/chat_list_state.dart';
import 'package:veagle/utils/chat/get_stream_sdk.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_app_bar.dart';

@RoutePage()
class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen> {
  late ChatListViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ref.read(chatListViewModelProvider.notifier);
    Future(() {
      viewModel.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    ChatListState state = ref.watch(chatListViewModelProvider);

    return StreamChatConfiguration(
      data: StreamChatConfigurationData(),
      child: StreamChat(
        client: chatClient,
        streamChatThemeData: StreamChatThemeData(
          colorTheme: StreamColorTheme.dark()
        ),
        child: Scaffold(
          // extendBodyBehindAppBar: true,
          backgroundColor: AppColors.globe,
          body: state.isLoading ? const Center(child: CircularProgressIndicator()) : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const VeagleAppBar(),
                      const SizedBox(width: 16,),
                      Padding(
                        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                        child: Text(LocaleKeys.chatListTitle.tr(), style: dmSansBold(color: Colors.white, fontSize: 17),),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: StreamChannelListView(
                    controller: viewModel.streamChannelListController,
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
      ),
    );
  }
}
