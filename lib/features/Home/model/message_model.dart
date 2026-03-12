import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String text;
  final String? media;
  final String senderid;
  final String receiverid;
  final Timestamp? timestamp;
  MessageModel({
    required this.text,
    this.media,
    required this.senderid,
    required this.receiverid,
    this.timestamp,
  });
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      text: json['text'] ?? '',
      media: json['media'],
      senderid: json['senderId'] ?? '',
      receiverid: json['receiverId'] ?? '',
      timestamp: json['timestamp'] as Timestamp?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'media': media,
      'senderId': senderid,
      'receiverId': receiverid,
      'timestamp': timestamp,
    };
  }
}
