import 'package:chatapp/bottommessagebar.dart';
import 'package:chatapp/pickimagenotifier.dart';
import 'package:chatapp/utils.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class chatui extends ConsumerStatefulWidget {
  const chatui({super.key});

  @override
  ConsumerState<chatui> createState() => _chatuiState();
}

class _chatuiState extends ConsumerState<chatui> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String? uploadurl = '';
  final currentUserId = "userA";

  void sendMessage() async {
    String text = _messageController.text.trim();
    if (text.isEmpty) return;
    if (ref.watch(imageProvider) != null) {
      uploadurl = await uploadimagetocloudinary(ref.watch(imageProvider));
    }
    await FirebaseFirestore.instance.collection('messages').add({
      'text': text,
      'media': uploadurl.toString(),
      'senderId': currentUserId,
      "receiverId": "userB",
      'timestamp': FieldValue.serverTimestamp(),
    });
    _messageController.clear();
    ref.read(imageProvider.notifier).clearImage();
    uploadurl = null;
    setState(() {});
    _scrollController.animateTo(
      0.0,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat App")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('messages')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                final messages = snapshot.data?.docs;
                if (!snapshot.hasData) {
                  return Center(child: SizedBox());
                }
                return ListView.builder(
                  controller: _scrollController,
                  itemCount: messages!.length,
                  reverse: true,
                  itemBuilder: (context, index) {
                    return Align(
                      alignment: messages[index]['senderId'] == currentUserId
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: messages[index]['senderId'] == currentUserId
                              ? Colors.blue
                              : Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:
                            (messages[index]['media'] != '' &&
                                messages[index]['media'] != null)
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
                                        image: NetworkImage(
                                          messages[index]['media'],
                                        ),
                                        fit: BoxFit.contain,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  Text(
                                    messages[index]['text'] ?? '',
                                    style: TextStyle(
                                      color:
                                          messages[index]['senderId'] ==
                                              currentUserId
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                messages[index]['text'] ?? '',
                                style: TextStyle(
                                  color:
                                      messages[index]['senderId'] ==
                                          currentUserId
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                      ),
                    );
                  },
                );
              },
            ),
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
                          // Row(
                          //   children: [
                          //     IconButton(
                          //       icon: Icon(Icons.add, color: Colors.blue),
                          //       onPressed: () {
                          //         ref.read(imageProvider.notifier).pickImage();
                          //         _selectedImage = ref.watch(imageProvider);
                          //       },
                          //     ),
                          //     Expanded(
                          //       child: Padding(
                          //         padding: const EdgeInsets.symmetric(
                          //           horizontal: 8,
                          //         ),
                          //         child: TextField(
                          //           controller: _messageController,
                          //           decoration: InputDecoration(
                          //             hintText: "Type a message",
                          //             border: OutlineInputBorder(
                          //               borderSide: BorderSide(width: 1),
                          //               borderRadius: BorderRadius.circular(22),
                          //             ),
                          //             filled: true,
                          //             fillColor: Colors.grey,
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //     IconButton(
                          //       icon: Icon(Icons.send, color: Colors.blue),
                          //       onPressed: sendMessage,
                          //     ),
                          //   ],
                          // ),
                          bottommessage(
                            messagecontroller: _messageController,
                            action: sendMessage,
                          ),
                        ],
                      );
                    },
                  )
                :
                  // : Row(
                  //     children: [
                  //       Consumer(
                  //         builder: (_, WidgetRef ref, __) {
                  //           return IconButton(
                  //             icon: Icon(Icons.add, color: Colors.blue),
                  //             onPressed: () {
                  //               ref.read(imageProvider.notifier).pickImage();
                  //               _selectedImage = ref.watch(imageProvider);
                  //             },
                  //           );
                  //         },
                  //       ),
                  //       Expanded(
                  //         child: Padding(
                  //           padding: const EdgeInsets.symmetric(horizontal: 8),
                  //           child: TextField(
                  //             controller: _messageController,
                  //             decoration: InputDecoration(
                  //               hintText: "Type a message",
                  //               border: OutlineInputBorder(
                  //                 borderSide: BorderSide(width: 1),
                  //                 borderRadius: BorderRadius.circular(22),
                  //               ),
                  //               filled: true,
                  //               fillColor: Colors.grey,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       IconButton(
                  //         icon: Icon(Icons.send, color: Colors.blue),
                  //         onPressed: sendMessage,
                  //       ),
                  //     ],
                  //   ),
                  bottommessage(
                    messagecontroller: _messageController,
                    action: sendMessage,
                  ),
          ),
        ],
      ),
    );
  }
}
