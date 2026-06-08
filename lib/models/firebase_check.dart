// lib/utils/firebase_check.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseCheck {
  // Kiểm tra Firebase đã khởi tạo chưa
  static Future<bool> checkInitialization() async {
    try {
      // Kiểm tra xem Firebase đã được khởi tạo chưa
      final app = Firebase.app();
      print('✅ Firebase app name: ${app.name}');
      print('✅ Firebase options: ${app.options.projectId}');
      return true;
    } catch (e) {
      print('❌ Firebase chưa được khởi tạo: $e');
      return false;
    }
  }

  // Kiểm tra kết nối Firestore
  static Future<bool> checkFirestoreConnection() async {
    try {
      // Thử ghi một document test
      final testDoc = await FirebaseFirestore.instance
          .collection('_test_connection')
          .doc('test')
          .set({
        'timestamp': FieldValue.serverTimestamp(),
        'message': 'Testing connection',
      });

      print('✅ Firestore connection successful');

      // Xóa document test
      await FirebaseFirestore.instance
          .collection('_test_connection')
          .doc('test')
          .delete();

      return true;
    } catch (e) {
      print('❌ Firestore connection failed: $e');
      return false;
    }
  }

  // Kiểm tra quyền đọc/ghi
  static Future<bool> checkPermissions() async {
    try {
      // Thử đọc một collection
      final snapshot = await FirebaseFirestore.instance
          .collection('appointments')
          .limit(1)
          .get();

      print('✅ Read permission OK');

      // Thử ghi
      final testId = DateTime.now().millisecondsSinceEpoch.toString();
      await FirebaseFirestore.instance
          .collection('_test_permission')
          .doc(testId)
          .set({
        'test': true,
        'timestamp': FieldValue.serverTimestamp(),
      });

      print('✅ Write permission OK');

      // Xóa test
      await FirebaseFirestore.instance
          .collection('_test_permission')
          .doc(testId)
          .delete();

      return true;
    } catch (e) {
      print('❌ Permission error: $e');
      return false;
    }
  }

  // Kiểm tra tất cả
  static Future<Map<String, bool>> runAllChecks() async {
    return {
      'initialization': await checkInitialization(),
      'connection': await checkFirestoreConnection(),
      'permissions': await checkPermissions(),
    };
  }
}
