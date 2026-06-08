// lib/models/medical_history_model.dart
class MedicalHistory {
  final String id;
  final int patientId;
  final String patientName;
  final int doctorId;
  final String doctorName;
  final String specialty;
  final String appointmentDate;
  final String time;
  final String status;
  final double price;
  final String symptoms;
  final String diagnosis;
  final String prescription;
  final String notes;
  final String followUpDate;

  MedicalHistory({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.appointmentDate,
    required this.time,
    required this.status,
    required this.price,
    required this.symptoms,
    required this.diagnosis,
    required this.prescription,
    required this.notes,
    required this.followUpDate,
  });

  // Chuyển đổi từ AppointmentModel
  factory MedicalHistory.fromAppointment(
    dynamic apt,
    String patientName,
    int patientId,
  ) {
    return MedicalHistory(
      id: apt.id,
      patientId: patientId,
      patientName: patientName,
      doctorId: int.tryParse(apt.doctorId) ?? 0,
      doctorName: apt.doctorName,
      specialty: 'Chuyên khoa',
      appointmentDate: apt.appointmentDate.toIso8601String(),
      time: apt.timeSlot,
      status: apt.statusText,
      price: apt.price,
      symptoms: apt.symptoms ?? 'Không có thông tin',
      diagnosis: apt.diagnosis ?? 'Đang chờ kết luận',
      prescription: apt.prescription ?? 'Chưa có đơn thuốc',
      notes: apt.notes ?? '',
      followUpDate: apt.followUpDate?.toIso8601String() ??
          DateTime.now().add(const Duration(days: 30)).toIso8601String(),
    );
  }
}
