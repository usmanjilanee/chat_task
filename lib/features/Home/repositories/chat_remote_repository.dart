import 'dart:typed_data';

import 'package:chatapp/features/Home/model/message_model.dart';
import 'package:chatapp/core/constants/firebase_constants.dart';
import 'package:chatapp/core/utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseServiceProvider = Provider((ref) {
  return ChatRemoteRepository();
});

class ChatRemoteRepository {
  ChatRemoteRepository();
  Stream<List<MessageModel>?> getDataFromFirestore() {
    try {
      return FirebaseFirestore.instance
          .collection(FirebaseConstants.chatCollection)
          .orderBy(FirebaseConstants.timestampField, descending: true)
          .snapshots()
          .map((snapshot) {
            return snapshot.docs
                .map((doc) => MessageModel.fromJson(doc.data()))
                .toList();
          });
    } catch (e) {
      throw "An error $e";
    }
  }

  Future<void> uploadToFirestore({
    required String text,
    required String currentUserId,
    Uint8List? imagedata,
  }) async {
    try {
      if (text.isEmpty) {
        throw "message is empty";
      }
      String? uploadurl;
      if (imagedata != null) {
        uploadurl = await uploadimagetocloudinary(imagedata);
      }
      await FirebaseFirestore.instance
          .collection(FirebaseConstants.chatCollection)
          .add({
            'text': text,
            'media': uploadurl,
            'senderId': currentUserId,
            'receiverId': "userB",
            'timestamp': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      throw e.toString();
    }
  }
}
