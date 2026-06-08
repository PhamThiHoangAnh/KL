// lib/services/appointment_service.dart
import '../models/appointment_model.dart';
import 'package:flutter/material.dart';

class AppointmentService {
  // Lưu trữ tạm thời trong RAM
  static final List<AppointmentModel> _appointments = [];

  // Khởi tạo dữ liệu mẫu
  static void initData() {
    if (_appointments.isNotEmpty) return;

    _appointments.addAll([
      // ==================== Nguyễn Văn An ====================
      AppointmentModel(
        id: 'APP001',
        userId: 'nguyenvanan',
        doctorId: '1',
        doctorName: 'BS.CKII Trần Bá Hiếu',
        appointmentDate: DateTime(2025, 6, 15, 8, 0),
        timeSlot: '08:00 - 08:30',
        status: 'completed',
        price: 300000,
        symptoms: 'Đau ngực, khó thở, hồi hộp',
        diagnosis: 'Rối loạn nhịp tim, tăng huyết áp độ 1',
        prescription: 'Amlodipin 5mg uống sáng, Metoprolol 25mg uống tối',
        notes: 'Tái khám sau 1 tháng, đo huyết áp hàng ngày',
        followUpDate: DateTime(2025, 7, 15),
      ),
      AppointmentModel(
        id: 'APP002',
        userId: 'nguyenvanan',
        doctorId: '9',
        doctorName: 'BS.CKII Nguyễn Thành Nam',
        appointmentDate: DateTime(2025, 5, 20, 10, 0),
        timeSlot: '10:00 - 10:30',
        status: 'completed',
        price: 200000,
        symptoms: 'Sốt cao 39 độ, ho nhiều',
        diagnosis: 'Viêm phổi cấp',
        prescription: 'Azithromycin 500mg/ngày, hạ sốt Paracetamol',
        notes: 'Uống đủ nước, nghỉ ngơi nhiều',
        followUpDate: DateTime(2025, 5, 27),
      ),
      AppointmentModel(
        id: 'APP003',
        userId: 'nguyenvanan',
        doctorId: '12',
        doctorName: 'BS.CKII Lê Công Định',
        appointmentDate: DateTime(2025, 6, 25, 14, 0),
        timeSlot: '14:00 - 14:30',
        status: 'confirmed',
        price: 250000,
        symptoms: 'Đau họng, khàn tiếng',
        diagnosis: 'Viêm thanh quản cấp',
        prescription: 'Kháng sinh, kháng viêm',
        notes: 'Hạn chế nói to, uống nước ấm',
        followUpDate: DateTime(2025, 7, 2),
      ),
      AppointmentModel(
        id: 'APP004',
        userId: 'nguyenvanan',
        doctorId: '6',
        doctorName: 'BS.CKII Nguyễn Mậu Thực',
        appointmentDate: DateTime(2025, 7, 5, 15, 30),
        timeSlot: '15:30 - 16:00',
        status: 'pending',
        price: 250000,
        symptoms: 'Đau nhức xương khớp',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),

      // ==================== Trần Thị Thanh Bình ====================
      AppointmentModel(
        id: 'APP005',
        userId: 'tranthithanhbinh',
        doctorId: '2',
        doctorName: 'BS.CKII Lê Thanh Bình',
        appointmentDate: DateTime(2025, 6, 10, 9, 0),
        timeSlot: '09:00 - 09:30',
        status: 'completed',
        price: 300000,
        symptoms: 'Hoa mắt, chóng mặt',
        diagnosis: 'Thiếu máu, hạ huyết áp',
        prescription: 'Sắt, acid folic, vitamin B12',
        notes: 'Ăn uống đủ chất, bổ sung dinh dưỡng',
        followUpDate: DateTime(2025, 7, 10),
      ),
      AppointmentModel(
        id: 'APP006',
        userId: 'tranthithanhbinh',
        doctorId: '12',
        doctorName: 'BS.CKII Lê Công Định',
        appointmentDate: DateTime(2025, 6, 18, 13, 30),
        timeSlot: '13:30 - 14:00',
        status: 'completed',
        price: 250000,
        symptoms: 'Ù tai, nghe kém',
        diagnosis: 'Viêm tai giữa mạn tính',
        prescription: 'Kháng sinh, thuốc nhỏ tai',
        notes: 'Giữ vệ sinh tai, tránh nước vào tai',
        followUpDate: DateTime(2025, 7, 18),
      ),
      AppointmentModel(
        id: 'APP007',
        userId: 'tranthithanhbinh',
        doctorId: '9',
        doctorName: 'BS.CKII Nguyễn Thành Nam',
        appointmentDate: DateTime(2025, 7, 1, 8, 30),
        timeSlot: '08:30 - 09:00',
        status: 'confirmed',
        price: 200000,
        symptoms: 'Con sốt, phát ban',
        diagnosis: 'Sốt siêu vi',
        prescription: 'Hạ sốt, bù nước điện giải',
        notes: 'Theo dõi nhiệt độ, cho uống nhiều nước',
        followUpDate: DateTime(2025, 7, 8),
      ),

      // ==================== Bùi Văn Cường ====================
      AppointmentModel(
        id: 'APP008',
        userId: 'buivancuong',
        doctorId: '3',
        doctorName: 'BS.CKII Vũ Kim Chi',
        appointmentDate: DateTime(2025, 6, 12, 11, 0),
        timeSlot: '11:00 - 11:30',
        status: 'completed',
        price: 350000,
        symptoms: 'Đau thắt ngực, khó thở',
        diagnosis: 'Bệnh mạch vành ổn định',
        prescription: 'Aspirin, Atorvastatin, Nitroglycerin',
        notes: 'Hạn chế gắng sức, kiểm tra định kỳ',
        followUpDate: DateTime(2025, 7, 12),
      ),
      AppointmentModel(
        id: 'APP009',
        userId: 'buivancuong',
        doctorId: '14',
        doctorName: 'BS.CKII Đào Trung Dũng',
        appointmentDate: DateTime(2025, 6, 22, 15, 0),
        timeSlot: '15:00 - 15:30',
        status: 'cancelled',
        price: 270000,
        symptoms: 'Đã hủy lịch',
        diagnosis: null,
        prescription: null,
        notes: 'Bệnh nhân hủy lịch do bận công việc',
        followUpDate: null,
      ),

      // ==================== Lê Đơn ====================
      AppointmentModel(
        id: 'APP010',
        userId: 'ledon',
        doctorId: '6',
        doctorName: 'BS.CKII Nguyễn Mậu Thực',
        appointmentDate: DateTime(2025, 6, 14, 8, 0),
        timeSlot: '08:00 - 08:30',
        status: 'completed',
        price: 250000,
        symptoms: 'Đau lưng mãn tính',
        diagnosis: 'Thoái hóa cột sống thắt lưng',
        prescription: 'Châm cứu, xoa bóp, thuốc giảm đau',
        notes: 'Tập vật lý trị liệu, tránh mang vác nặng',
        followUpDate: DateTime(2025, 7, 14),
      ),
      AppointmentModel(
        id: 'APP011',
        userId: 'ledon',
        doctorId: '1',
        doctorName: 'BS.CKII Trần Bá Hiếu',
        appointmentDate: DateTime(2025, 6, 28, 9, 30),
        timeSlot: '09:30 - 10:00',
        status: 'confirmed',
        price: 300000,
        symptoms: 'Huyết áp không ổn định',
        diagnosis: 'Tăng huyết áp',
        prescription: 'Điều chỉnh liều thuốc',
        notes: 'Theo dõi huyết áp hàng ngày',
        followUpDate: DateTime(2025, 7, 28),
      ),

      // ==================== Lê Thị Huyền ====================
      AppointmentModel(
        id: 'APP012',
        userId: 'lethihuyen',
        doctorId: '7',
        doctorName: 'BS.CKII Nguyễn Minh Trang',
        appointmentDate: DateTime(2025, 6, 16, 14, 30),
        timeSlot: '14:30 - 15:00',
        status: 'completed',
        price: 250000,
        symptoms: 'Đau đầu mạn tính',
        diagnosis: 'Migraine',
        prescription: 'Thuốc dự phòng migraine, tránh stress',
        notes: 'Nghỉ ngơi đầy đủ, tránh ánh sáng mạnh',
        followUpDate: DateTime(2025, 7, 16),
      ),
      AppointmentModel(
        id: 'APP013',
        userId: 'lethihuyen',
        doctorId: '2',
        doctorName: 'BS.CKII Lê Thanh Bình',
        appointmentDate: DateTime(2025, 7, 3, 10, 30),
        timeSlot: '10:30 - 11:00',
        status: 'pending',
        price: 300000,
        symptoms: 'Khám tổng quát',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),

      // ==================== Hoàng Thị Cẩm Nhung ====================
      AppointmentModel(
        id: 'APP014',
        userId: 'hoangthicamnhung',
        doctorId: '15',
        doctorName: 'BS.CKII Đồng Văn Thành',
        appointmentDate: DateTime(2025, 6, 19, 8, 30),
        timeSlot: '08:30 - 09:00',
        status: 'completed',
        price: 280000,
        symptoms: 'Mệt mỏi, chán ăn',
        diagnosis: 'Suy nhược cơ thể',
        prescription: 'Bổ sung vitamin, tăng cường dinh dưỡng',
        notes: 'Ăn uống điều độ, ngủ đủ giấc',
        followUpDate: DateTime(2025, 7, 19),
      ),
      AppointmentModel(
        id: 'APP015',
        userId: 'hoangthicamnhung',
        doctorId: '4',
        doctorName: 'BS.CKII Phạm Trần Linh',
        appointmentDate: DateTime(2025, 7, 8, 16, 0),
        timeSlot: '16:00 - 16:30',
        status: 'confirmed',
        price: 320000,
        symptoms: 'Hồi hộp, lo âu',
        diagnosis: 'Rối loạn lo âu',
        prescription: 'Thuốc an thần, tư vấn tâm lý',
        notes: 'Tập thở sâu, thư giãn',
        followUpDate: DateTime(2025, 7, 22),
      ),

      // ==================== Hồ Văn Lâu ====================
      AppointmentModel(
        id: 'APP016',
        userId: 'hovanlau',
        doctorId: '8',
        doctorName: 'BS.CKII Phạm Phương Đông',
        appointmentDate: DateTime(2025, 6, 21, 9, 0),
        timeSlot: '09:00 - 09:30',
        status: 'completed',
        price: 280000,
        symptoms: 'Đau nhức toàn thân',
        diagnosis: 'Thoái hóa khớp',
        prescription: 'Thuốc giảm đau, tiêm khớp, vật lý trị liệu',
        notes: 'Tập thể dục nhẹ nhàng, giữ ấm cơ thể',
        followUpDate: DateTime(2025, 7, 21),
      ),

      // ==================== Hoàng Đình Phòng ====================
      AppointmentModel(
        id: 'APP017',
        userId: 'hoangdinhphong',
        doctorId: '13',
        doctorName: 'BS.CKII Vũ Trung Lương',
        appointmentDate: DateTime(2025, 6, 24, 11, 0),
        timeSlot: '11:00 - 11:30',
        status: 'completed',
        price: 250000,
        symptoms: 'Viêm họng tái phát',
        diagnosis: 'Viêm amidan mạn tính',
        prescription: 'Kháng sinh, súc miệng nước muối',
        notes: 'Cân nhắc cắt amidan nếu tái phát nhiều',
        followUpDate: DateTime(2025, 7, 24),
      ),
      AppointmentModel(
        id: 'APP018',
        userId: 'hoangdinhphong',
        doctorId: '10',
        doctorName: 'BS.CKII Phạm Công Khắc',
        appointmentDate: DateTime(2025, 7, 10, 14, 0),
        timeSlot: '14:00 - 14:30',
        status: 'pending',
        price: 200000,
        symptoms: 'Con ho, sổ mũi',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),

      // ==================== Võ Văn Linh ====================
      AppointmentModel(
        id: 'APP019',
        userId: 'vovanlinh',
        doctorId: '5',
        doctorName: 'BS.CKII Nguyễn Thị Hoa',
        appointmentDate: DateTime(2025, 6, 26, 10, 0),
        timeSlot: '10:00 - 10:30',
        status: 'confirmed',
        price: 320000,
        symptoms: 'Khám tim mạch định kỳ',
        diagnosis: 'Sức khỏe tim mạch tốt',
        prescription: 'Tiếp tục chế độ hiện tại',
        notes: 'Tái khám sau 3 tháng',
        followUpDate: DateTime(2025, 9, 26),
      ),

      // ==================== Võ Duy Tứ ====================
      AppointmentModel(
        id: 'APP020',
        userId: 'voduy tu',
        doctorId: '11',
        doctorName: 'BS.CKII Lê Sỹ Hùng',
        appointmentDate: DateTime(2025, 7, 2, 13, 0),
        timeSlot: '13:00 - 13:30',
        status: 'confirmed',
        price: 220000,
        symptoms: 'Con chậm tăng cân',
        diagnosis: 'Suy dinh dưỡng nhẹ',
        prescription: 'Bổ sung dinh dưỡng, tư vấn chế độ ăn',
        notes: 'Tái khám sau 2 tuần',
        followUpDate: DateTime(2025, 7, 16),
      ),

      // ==================== Huỳnh Đình Ngọc ====================
      AppointmentModel(
        id: 'APP021',
        userId: 'huynhdinhngoc',
        doctorId: '1',
        doctorName: 'BS.CKII Trần Bá Hiếu',
        appointmentDate: DateTime(2025, 7, 6, 15, 0),
        timeSlot: '15:00 - 15:30',
        status: 'pending',
        price: 300000,
        symptoms: 'Khám tim mạch',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),

      // ==================== Lê Thị Ngọc Thanh ====================
      AppointmentModel(
        id: 'APP022',
        userId: 'lethingocthanh',
        doctorId: '6',
        doctorName: 'BS.CKII Nguyễn Mậu Thực',
        appointmentDate: DateTime(2025, 6, 30, 8, 0),
        timeSlot: '08:00 - 08:30',
        status: 'completed',
        price: 250000,
        symptoms: 'Đau cổ vai gáy',
        diagnosis: 'Thoái hóa cột sống cổ',
        prescription: 'Châm cứu, xoa bóp, thuốc giảm đau',
        notes: 'Tránh ngồi nhiều, thay đổi tư thế thường xuyên',
        followUpDate: DateTime(2025, 7, 30),
      ),
      AppointmentModel(
        id: 'APP023',
        userId: 'lethingocthanh',
        doctorId: '9',
        doctorName: 'BS.CKII Nguyễn Thành Nam',
        appointmentDate: DateTime(2025, 7, 12, 9, 30),
        timeSlot: '09:30 - 10:00',
        status: 'pending',
        price: 200000,
        symptoms: 'Con sốt nhẹ',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),

      // ==================== Dương Văn Thuận ====================
      AppointmentModel(
        id: 'APP024',
        userId: 'duongvanthuan',
        doctorId: '2',
        doctorName: 'BS.CKII Lê Thanh Bình',
        appointmentDate: DateTime(2025, 7, 4, 14, 0),
        timeSlot: '14:00 - 14:30',
        status: 'confirmed',
        price: 300000,
        symptoms: 'Đo huyết áp định kỳ',
        diagnosis: 'Huyết áp ổn định',
        prescription: 'Tiếp tục thuốc cũ',
        notes: 'Tái khám sau 2 tháng',
        followUpDate: DateTime(2025, 9, 4),
      ),

      // ==================== Hoàng Quốc Tiến ====================
      AppointmentModel(
        id: 'APP025',
        userId: 'hoangquoctien',
        doctorId: '15',
        doctorName: 'BS.CKII Đồng Văn Thành',
        appointmentDate: DateTime(2025, 7, 9, 11, 0),
        timeSlot: '11:00 - 11:30',
        status: 'pending',
        price: 280000,
        symptoms: 'Khám tổng quát',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),

      // ==================== Trần Quý ====================
      AppointmentModel(
        id: 'APP026',
        userId: 'tranquy',
        doctorId: '12',
        doctorName: 'BS.CKII Lê Công Định',
        appointmentDate: DateTime(2025, 7, 11, 13, 30),
        timeSlot: '13:30 - 14:00',
        status: 'confirmed',
        price: 250000,
        symptoms: 'Viêm xoang',
        diagnosis: 'Viêm xoang hàm',
        prescription: 'Kháng sinh, kháng viêm, xịt mũi',
        notes: 'Vệ sinh mũi hàng ngày bằng nước muối',
        followUpDate: DateTime(2025, 7, 25),
      ),
      AppointmentModel(
        id: 'APP027',
        userId: 'tranquy',
        doctorId: '3',
        doctorName: 'BS.CKII Vũ Kim Chi',
        appointmentDate: DateTime(2025, 7, 15, 15, 30),
        timeSlot: '15:30 - 16:00',
        status: 'pending',
        price: 350000,
        symptoms: 'Khám tim mạch',
        diagnosis: null,
        prescription: null,
        notes: 'Đang chờ khám',
        followUpDate: null,
      ),
    ]);

    print('✅ Đã khởi tạo ${_appointments.length} lịch hẹn mẫu');
  }

  // Thêm lịch hẹn mới
  static Future<void> addAppointment(AppointmentModel appointment) async {
    _appointments.add(appointment);
    print('✅ Đã thêm lịch hẹn: ${appointment.id}');
  }

  // Lấy danh sách lịch hẹn của một user
  static List<AppointmentModel> getAppointmentsByUser(String userId) {
    return _appointments
        .where((a) => a.userId == userId)
        .toList()
        .reversed
        .toList();
  }

  // Lấy danh sách lịch hẹn của bác sĩ
  static List<AppointmentModel> getAppointmentsByDoctor(String doctorId) {
    return _appointments.where((a) => a.doctorId == doctorId).toList();
  }

  // Lấy tất cả lịch hẹn
  static List<AppointmentModel> getAllAppointments() {
    return _appointments;
  }

  // Cập nhật trạng thái
  static Future<void> updateStatus(
      String appointmentId, String newStatus) async {
    final index = _appointments.indexWhere((a) => a.id == appointmentId);
    if (index != -1) {
      final old = _appointments[index];
      _appointments[index] = AppointmentModel(
        id: old.id,
        userId: old.userId,
        doctorId: old.doctorId,
        doctorName: old.doctorName,
        appointmentDate: old.appointmentDate,
        timeSlot: old.timeSlot,
        status: newStatus,
        price: old.price,
        symptoms: old.symptoms,
        diagnosis: old.diagnosis,
        prescription: old.prescription,
        notes: old.notes,
        followUpDate: old.followUpDate,
      );
    }
  }
}
