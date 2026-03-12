import 'package:chatapp/core/providers/pickimagenotifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomMessage extends StatelessWidget {
  TextEditingController messagecontroller = TextEditingController();
  VoidCallback? action;
  BottomMessage({super.key, this.action, required this.messagecontroller});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Consumer(
          builder: (_, WidgetRef ref, __) {
            return IconButton(
              icon: Icon(Icons.add, color: Colors.blue),
              onPressed: () {
                ref.read(imageProvider.notifier).pickImage();
              },
            );
          },
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextField(
              controller: messagecontroller,
              decoration: InputDecoration(
                hintText: "Type a message",
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 1),
                  borderRadius: BorderRadius.circular(22),
                ),
                filled: true,
                fillColor: Colors.grey,
              ),
            ),
          ),
        ),
        IconButton(
          icon: Icon(Icons.send, color: Colors.blue),
          onPressed: action,
        ),
      ],
    );
  }
}
