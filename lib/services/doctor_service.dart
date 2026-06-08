import 'package:cloud_firestore/cloud_firestore.dart';

class DoctorService {
  final db = FirebaseFirestore.instance;

  Stream getDoctors() {
    return db.collection("doctors").snapshots();
  }

  Future addDoctor(String name, String spec) async {
    await db.collection("doctors").add({
      "name": name,
      "specialty": spec,
    });
  }

  Future deleteDoctor(String id) async {
    await db.collection("doctors").doc(id).delete();
  }
}
