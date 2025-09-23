import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:veagle/presentation/main/chat/new_chat/state/new_chat_state.dart';
import 'package:veagle/utils/chat/get_stream_sdk.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';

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
    Future(() {
      viewModel.init(widget.friendUUID);
    });
  }

  @override
  Widget build(BuildContext context) {
    NewChatState state = ref.watch(newChatViewModelProvider);
    return StreamChatConfiguration(
      data: StreamChatConfigurationData(),
      child: StreamChat(
        client: chatClient,
        streamChatThemeData: StreamChatThemeData(
            colorTheme: StreamColorTheme.dark()
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: state.isLoading ? const ColoredBox(
            color: AppColors.globe,
            child:Center(
              child: CircularProgressIndicator(),
            )
          ) : StreamChannel(
            channel: viewModel.channel,
            child: Scaffold(
              backgroundColor: AppColors.globe,
              resizeToAvoidBottomInset: true,
              appBar: StreamChannelHeader(
                onBackPressed: () {
                  appRouter.maybePop();
                },
              ),
              body: Column(
                children: [
                  Expanded(child: StreamChannel(
                      channel: viewModel.channel,
                      child: const StreamMessageListView()
                  )),
                  const SafeArea(
                    child: StreamMessageInput(
                      showCommandsButton: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

