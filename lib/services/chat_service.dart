import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final db = FirebaseFirestore.instance;

  String chatId(String a, String b) {
    return a.hashCode <= b.hashCode ? "$a-$b" : "$b-$a";
  }

  Stream messages(String chatId) {
    return db
        .collection("chats")
        .doc(chatId)
        .collection("messages")
        .orderBy("time")
        .snapshots();
  }

  Future send(String chatId, String senderId, String text) async {
    await db.collection("chats").doc(chatId).collection("messages").add({
      "senderId": senderId,
      "text": text,
      "time": Timestamp.now(),
    });
  }
}
