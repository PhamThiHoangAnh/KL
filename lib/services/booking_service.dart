import 'package:cloud_firestore/cloud_firestore.dart';

class BookingService {
  final db = FirebaseFirestore.instance;

  Future book({
    required String doctorId,
    required String userId,
    required String time,
    required String date,
  }) async {
    final check = await db
        .collection("appointments")
        .where("doctorId", isEqualTo: doctorId)
        .where("time", isEqualTo: time)
        .where("date", isEqualTo: date)
        .get();

    if (check.docs.isNotEmpty) {
      throw "Slot đã được đặt";
    }

    await db.collection("appointments").add({
      "doctorId": doctorId,
      "userId": userId,
      "time": time,
      "date": date,
      "status": "pending",
    });
  }

  Stream getByUser(String uid) {
    return db
        .collection("appointments")
        .where("userId", isEqualTo: uid)
        .snapshots();
  }

  Future delete(String id) async {
    await db.collection("appointments").doc(id).delete();
  }
}
