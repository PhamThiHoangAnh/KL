import 'dart:ui';

class AppointmentHistory {
  final String id;
  final String patientName;
  final String patientPhone;
  final String doctorName;
  final String doctorDegree;
  final String specialty;
  final DateTime appointmentDate;
  final String timeSlot;
  final String reason;
  final String status;
  final double price;
  final String? diagnosis;
  final String? prescription;
  final String? notes;

  AppointmentHistory({
    required this.id,
    required this.patientName,
    required this.patientPhone,
    required this.doctorName,
    required this.doctorDegree,
    required this.specialty,
    required this.appointmentDate,
    required this.timeSlot,
    required this.reason,
    required this.status,
    required this.price,
    this.diagnosis,
    this.prescription,
    this.notes,
  });

  factory AppointmentHistory.fromMap(Map<String, dynamic> map) {
    return AppointmentHistory(
      id: map['id'],
      patientName: map['patientName'],
      patientPhone: map['patientPhone'],
      doctorName: map['doctorName'],
      doctorDegree: map['doctorDegree'],
      specialty: map['specialty'],
      appointmentDate: DateTime.parse(map['appointmentDate']),
      timeSlot: map['timeSlot'],
      reason: map['reason'],
      status: map['status'],
      price: map['price'],
      diagnosis: map['diagnosis'],
      prescription: map['prescription'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientName': patientName,
      'patientPhone': patientPhone,
      'doctorName': doctorName,
      'doctorDegree': doctorDegree,
      'specialty': specialty,
      'appointmentDate': appointmentDate.toIso8601String(),
      'timeSlot': timeSlot,
      'reason': reason,
      'status': status,
      'price': price,
      'diagnosis': diagnosis,
      'prescription': prescription,
      'notes': notes,
    };
  }

  String get formattedDate {
    return '${appointmentDate.day}/${appointmentDate.month}/${appointmentDate.year}';
  }

  String get formattedPrice {
    return '${price.toStringAsFixed(0)} VNĐ';
  }

  Color get statusColor {
    switch (status) {
      case 'completed':
        return const Color(0xFF4CAF50);
      case 'pending':
        return const Color(0xFFFF9800);
      case 'cancelled':
        return const Color(0xFFF44336);
      case 'upcoming':
        return const Color(0xFF2196F3);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  String get statusText {
    switch (status) {
      case 'completed':
        return 'Đã khám';
      case 'pending':
        return 'Chờ xác nhận';
      case 'cancelled':
        return 'Đã hủy';
      case 'upcoming':
        return 'Sắp diễn ra';
      default:
        return status;
    }
  }
}
