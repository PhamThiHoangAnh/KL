// lib/models/appointment_model.dart
import 'dart:ui';

import 'package:flutter/material.dart';

class AppointmentModel {
  final String id;
  final String userId;
  final String doctorId;
  final String doctorName;
  final DateTime appointmentDate;
  final String timeSlot;
  final String status; // pending, confirmed, cancelled, completed
  final double price;
  final String? symptoms;
  final String? diagnosis;
  final String? prescription;
  final String? notes;
  final DateTime? followUpDate;

  AppointmentModel({
    required this.id,
    required this.userId,
    required this.doctorId,
    required this.doctorName,
    required this.appointmentDate,
    required this.timeSlot,
    required this.status,
    required this.price,
    this.symptoms,
    this.diagnosis,
    this.prescription,
    this.notes,
    this.followUpDate,
  });

  // Chuyển đổi từ Map
  factory AppointmentModel.fromMap(Map<String, dynamic> map, String id) {
    return AppointmentModel(
      id: id,
      userId: map['userId'] ?? '',
      doctorId: map['doctorId'] ?? '',
      doctorName: map['doctorName'] ?? '',
      appointmentDate: DateTime.parse(map['appointmentDate']),
      timeSlot: map['timeSlot'] ?? '',
      status: map['status'] ?? 'pending',
      price: (map['price'] ?? 0).toDouble(),
      symptoms: map['symptoms'],
      diagnosis: map['diagnosis'],
      prescription: map['prescription'],
      notes: map['notes'],
      followUpDate: map['followUpDate'] != null
          ? DateTime.parse(map['followUpDate'])
          : null,
    );
  }

  // Chuyển đổi sang Map
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'appointmentDate': appointmentDate.toIso8601String(),
      'timeSlot': timeSlot,
      'status': status,
      'price': price,
      'symptoms': symptoms,
      'diagnosis': diagnosis,
      'prescription': prescription,
      'notes': notes,
      'followUpDate': followUpDate?.toIso8601String(),
    };
  }

  // Lấy text trạng thái tiếng Việt
  String get statusText {
    switch (status) {
      case 'pending':
        return 'Chờ khám';
      case 'confirmed':
        return 'Đã xác nhận';
      case 'completed':
        return 'Đã khám';
      case 'cancelled':
        return 'Đã hủy';
      default:
        return status;
    }
  }

  // Lấy màu sắc theo trạng thái
  Color get statusColor {
    switch (status) {
      case 'pending':
        return const Color(0xFFFF9800);
      case 'confirmed':
        return const Color(0xFF2196F3);
      case 'completed':
        return const Color(0xFF4CAF50);
      case 'cancelled':
        return const Color(0xFFF44336);
      default:
        return Colors.grey;
    }
  }
}
