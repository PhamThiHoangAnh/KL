// ignore: unused_import
import 'package:flutter/material.dart';

class MedicalHistory {
  final int id;
  final int patientId;
  final String patientName;
  final int doctorId;
  final String doctorName;
  final String specialty;
  final String appointmentDate;
  final String time;
  final String diagnosis;
  final String symptoms;
  final String prescription;
  final String notes;
  final String status;
  final double price;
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
    required this.diagnosis,
    required this.symptoms,
    required this.prescription,
    required this.notes,
    required this.status,
    required this.price,
    required this.followUpDate,
  });
}

class MedicalHistoryData {
  static List<MedicalHistory> getMedicalHistory() {
    return [
      MedicalHistory(
        id: 1,
        patientId: 1,
        patientName: "Nguyễn Văn An",
        doctorId: 1,
        doctorName: "Trần Bá Hiếu",
        specialty: "Tim Mạch",
        appointmentDate: "2024-01-15",
        time: "09:00",
        diagnosis: "Cảm cúm thông thường",
        symptoms: "Sốt nhẹ 38°C, ho khan, đau họng, mệt mỏi",
        prescription:
            "Paracetamol 500mg x 3 ngày, uống khi sốt\nThuốc ho thảo dược\nVitamin C 1000mg",
        notes: "Bệnh nhân cần nghỉ ngơi, uống nhiều nước ấm, ăn thức ăn lỏng",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-01-22",
      ),
      MedicalHistory(
        id: 2,
        patientId: 1,
        patientName: "Nguyễn Văn An",
        doctorId: 2,
        doctorName: "Lê Thanh Bình",
        specialty: "Tim Mạch",
        appointmentDate: "2024-02-10",
        time: "10:30",
        diagnosis: "Tăng huyết áp nhẹ",
        symptoms: "Hoa mắt, chóng mặt, đau đầu vùng chẩm",
        prescription:
            "Amlodipine 5mg, uống mỗi sáng\nKiểm tra huyết áp hàng ngày",
        notes: "Giảm muối trong khẩu phần ăn, tập thể dục nhẹ nhàng",
        status: "Đã khám",
        price: 70000,
        followUpDate: "2024-02-25",
      ),
      MedicalHistory(
        id: 3,
        patientId: 2,
        patientName: "Trần Thị Thanh Bình",
        doctorId: 6,
        doctorName: "Nguyễn Mậu Thực",
        specialty: "Y Học Cổ Truyền",
        appointmentDate: "2024-01-20",
        time: "14:00",
        diagnosis: "Thoái hóa cột sống cổ",
        symptoms: "Đau cổ, đau vai gáy, tê bì tay",
        prescription:
            "Châm cứu 5 buổi\nThuốc nam: Cao lỏng xương khớp\nXoa bóp bấm huyệt",
        notes: "Tái khám sau 1 tuần, tránh mang vác nặng",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-01-27",
      ),
      MedicalHistory(
        id: 4,
        patientId: 2,
        patientName: "Trần Thị Thanh Bình",
        doctorId: 7,
        doctorName: "Nguyễn Minh Trang",
        specialty: "Y Học Cổ Truyền",
        appointmentDate: "2024-02-05",
        time: "15:30",
        diagnosis: "Rối loạn tiêu hóa",
        symptoms: "Đầy bụng, khó tiêu, ăn không ngon",
        prescription: "Thuốc bắc: Bình vị tán\nChế độ ăn: Ăn chậm, nhai kỹ",
        notes: "Tránh đồ sống lạnh, ăn nhiều rau xanh",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-02-19",
      ),
      MedicalHistory(
        id: 5,
        patientId: 3,
        patientName: "Bùi Văn Cường",
        doctorId: 9,
        doctorName: "Nguyễn Thành Nam",
        specialty: "Nhi Khoa",
        appointmentDate: "2024-01-25",
        time: "08:30",
        diagnosis: "Viêm phế quản cấp",
        symptoms: "Ho nhiều, sốt 39°C, khó thở nhẹ",
        prescription:
            "Kháng sinh Amoxicillin 250mg\nThuốc ho long đờm\nHạ sốt khi cần",
        notes: "Cho trẻ uống nhiều nước ấm, vệ sinh mũi họng",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-02-01",
      ),
      MedicalHistory(
        id: 6,
        patientId: 3,
        patientName: "Bùi Văn Cường",
        doctorId: 10,
        doctorName: "Phạm Công Khắc",
        specialty: "Nhi Khoa",
        appointmentDate: "2024-02-18",
        time: "09:00",
        diagnosis: "Sốt siêu vi",
        symptoms: "Sốt cao 39.5°C, đau nhức cơ, chán ăn",
        prescription: "Hạ sốt paracetamol mỗi 6h\nBùi nước điện giải",
        notes: "Theo dõi nhiệt độ, nếu sốt kéo dài >3 ngày tái khám",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-02-25",
      ),
      MedicalHistory(
        id: 7,
        patientId: 4,
        patientName: "Lê Đơn",
        doctorId: 12,
        doctorName: "Lê Công Định",
        specialty: "Tai Mũi Họng",
        appointmentDate: "2024-01-28",
        time: "13:00",
        diagnosis: "Viêm họng hạt mãn tính",
        symptoms: "Đau họng, khàn tiếng, vướng họng",
        prescription: "Kháng sinh, thuốc xịt họng\nSúc miệng nước muối",
        notes: "Hạn chế nói to, uống nước ấm thường xuyên",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-02-11",
      ),
      MedicalHistory(
        id: 8,
        patientId: 5,
        patientName: "Lê Thị Huyền",
        doctorId: 15,
        doctorName: "Đồng Văn Thành",
        specialty: "Nội Tổng Hợp",
        appointmentDate: "2024-02-01",
        time: "11:00",
        diagnosis: "Thiếu máu do thiếu sắt",
        symptoms: "Mệt mỏi, da xanh, hoa mắt khi đứng lên",
        prescription:
            "Sắt uống mỗi ngày, vitamin B12\nTăng cường thực phẩm giàu sắt",
        notes: "Xét nghiệm máu sau 1 tháng",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-03-01",
      ),
      MedicalHistory(
        id: 9,
        patientId: 6,
        patientName: "Hoàng Thị Cẩm Nhung",
        doctorId: 1,
        doctorName: "Trần Bá Hiếu",
        specialty: "Tim Mạch",
        appointmentDate: "2024-02-08",
        time: "14:30",
        diagnosis: "Rối loạn nhịp tim",
        symptoms: "Đánh trống ngực, hồi hộp, khó thở khi gắng sức",
        prescription: "Thuốc điều hòa nhịp tim\nTheo dõi điện tim",
        notes: "Tránh cà phê, rượu bia, tập thể dục nhẹ",
        status: "Đã khám",
        price: 70000,
        followUpDate: "2024-02-22",
      ),
      MedicalHistory(
        id: 10,
        patientId: 7,
        patientName: "Hồ Văn Lâu",
        doctorId: 6,
        doctorName: "Nguyễn Mậu Thực",
        specialty: "Y Học Cổ Truyền",
        appointmentDate: "2024-02-12",
        time: "09:30",
        diagnosis: "Đau thần kinh tọa",
        symptoms: "Đau từ lưng xuống chân, tê bì, khó đi lại",
        prescription: "Châm cứu, xoa bóp, thuốc nam",
        notes: "Tránh ngồi lâu, tập bài tập kéo dãn cột sống",
        status: "Đang điều trị",
        price: 50000,
        followUpDate: "2024-02-26",
      ),
      MedicalHistory(
        id: 11,
        patientId: 8,
        patientName: "Hoàng Đình Phòng",
        doctorId: 9,
        doctorName: "Nguyễn Thành Nam",
        specialty: "Nhi Khoa",
        appointmentDate: "2024-02-15",
        time: "10:00",
        diagnosis: "Tay chân miệng",
        symptoms: "Loét miệng, nổi ban hồng ở tay chân, sốt nhẹ",
        prescription: "Hạ sốt, bù nước, vệ sinh răng miệng",
        notes: "Cách ly trẻ, vệ sinh đồ dùng cá nhân",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-02-22",
      ),
      MedicalHistory(
        id: 12,
        patientId: 9,
        patientName: "Võ Văn Linh",
        doctorId: 12,
        doctorName: "Lê Công Định",
        specialty: "Tai Mũi Họng",
        appointmentDate: "2024-02-20",
        time: "15:00",
        diagnosis: "Viêm xoang cấp",
        symptoms: "Đau nhức vùng mặt, chảy mũi xanh, nghẹt mũi",
        prescription: "Kháng sinh, thuốc xịt mũi, rửa mũi bằng nước muối",
        notes: "Tái khám sau 5 ngày",
        status: "Chờ khám",
        price: 50000,
        followUpDate: "2024-02-27",
      ),
      MedicalHistory(
        id: 13,
        patientId: 10,
        patientName: "Võ Duy Tứ",
        doctorId: 15,
        doctorName: "Đồng Văn Thành",
        specialty: "Nội Tổng Hợp",
        appointmentDate: "2024-02-22",
        time: "08:00",
        diagnosis: "Đái tháo đường type 2",
        symptoms: "Khát nhiều, tiểu nhiều, ăn nhiều nhưng sút cân",
        prescription:
            "Metformin 500mg x 2 lần/ngày\nChế độ ăn kiêng, tập thể dục",
        notes: "Kiểm tra đường huyết thường xuyên",
        status: "Đã khám",
        price: 50000,
        followUpDate: "2024-03-07",
      ),
    ];
  }

  // Lấy lịch sử theo bệnh nhân
  static List<MedicalHistory> getHistoryByPatient(int patientId) {
    return getMedicalHistory()
        .where((history) => history.patientId == patientId)
        .toList();
  }

  // Lấy lịch sử theo bác sĩ
  static List<MedicalHistory> getHistoryByDoctor(int doctorId) {
    return getMedicalHistory()
        .where((history) => history.doctorId == doctorId)
        .toList();
  }

  // Lấy lịch sử theo trạng thái
  static List<MedicalHistory> getHistoryByStatus(String status) {
    return getMedicalHistory()
        .where((history) => history.status == status)
        .toList();
  }

  // Tìm kiếm lịch sử
  static List<MedicalHistory> searchHistory(String keyword) {
    if (keyword.isEmpty) return getMedicalHistory();
    return getMedicalHistory()
        .where((history) =>
            history.patientName.toLowerCase().contains(keyword.toLowerCase()) ||
            history.doctorName.toLowerCase().contains(keyword.toLowerCase()) ||
            history.diagnosis.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  // Thống kê số lần khám theo bệnh nhân
  static Map<String, int> getPatientVisitStats() {
    Map<String, int> stats = {};
    for (var history in getMedicalHistory()) {
      stats[history.patientName] = (stats[history.patientName] ?? 0) + 1;
    }
    return stats;
  }
}
