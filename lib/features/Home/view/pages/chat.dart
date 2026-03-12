import 'package:chatapp/features/Home/model/message_model.dart';
import 'package:chatapp/features/Home/view/widgets/bottom_message_bar.dart';
import 'package:chatapp/features/Home/viewModel/chat_viewmodel.dart';
import 'package:chatapp/core/currentuserprovider.dart';
import 'package:chatapp/core/providers/pickimagenotifier.dart';
import 'package:chatapp/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatUi extends ConsumerStatefulWidget {
  const ChatUi({super.key});

  @override
  ConsumerState<ChatUi> createState() => _ChatUiState();
}

class _ChatUiState extends ConsumerState<ChatUi> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void scroll() {
    _scrollController.animateTo(
      0.0,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    String currentUserId = ref.watch(currentuser);
    AsyncValue<List<MessageModel>?> message = ref.watch(messageProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Chat App")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          message.when(
            data: ((data) {
              return Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: data!.length,
                  reverse: true,
                  itemBuilder: (context, index) {
                    return Align(
                      alignment: data[index].senderid == currentUserId
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: data[index].senderid == currentUserId
                              ? AppPallete.primaryBubbleColor
                              : AppPallete.secondaryBubbleColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:
                            (data[index].media != '' &&
                                data[index].media != null)
                            ? Column(
                                children: [
                                  Container(
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.2,
                                    width:
                                        MediaQuery.of(context).size.width * 0.2,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(data[index].media!),
                                        fit: BoxFit.contain,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  Text(
                                    data[index].text,
                                    style: TextStyle(
                                      color:
                                          data[index].senderid == currentUserId
                                          ? AppPallete.primaryMessageColor
                                          : AppPallete.secondaryMessageColor,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                data[index].text,
                                style: TextStyle(
                                  color: data[index].senderid == currentUserId
                                      ? AppPallete.primaryMessageColor
                                      : AppPallete.secondaryMessageColor,
                                ),
                              ),
                      ),
                    );
                  },
                ),
              );
            }),
            error: ((error, _) => Text(error.toString())),
            loading: (() {
              return SizedBox();
            }),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.grey[200],
            child: ref.watch(imageProvider) != null
                ? Consumer(
                    builder: (_, WidgetRef ref, __) {
                      var imagebyte = ref.watch(
                        imageProvider.select((val) => val),
                      );
                      return Column(
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.height * 0.3,
                            width: MediaQuery.of(context).size.width * 0.3,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: MemoryImage(imagebyte!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          BottomMessage(
                            messagecontroller: _messageController,
                            action: () {
                              ref
                                  .read(uploadProvider.notifier)
                                  .uploadToFirestore(
                                    text: _messageController.text.trim(),
                                  );
                              _messageController.clear();
                              scroll();
                            },
                          ),
                        ],
                      );
                    },
                  )
                : BottomMessage(
                    messagecontroller: _messageController,
                    action: () {
                      ref
                          .read(uploadProvider.notifier)
                          .uploadToFirestore(
                            text: _messageController.text.trim(),
                          );
                      _messageController.clear();
                      scroll();
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
