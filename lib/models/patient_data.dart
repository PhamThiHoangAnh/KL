import 'patient.dart';

class PatientData {
  // Danh sách bệnh nhân từ dữ liệu bạn cung cấp
  static final List<Patient> _patients = [
    Patient(
        id: 1,
        name: "Nguyễn Văn An",
        phone: "0901111111",
        address: "Huế",
        patientCode: 1),
    Patient(
        id: 2,
        name: "Trần Thị Thanh Bình",
        phone: "0902222222",
        address: "Đà Nẵng",
        patientCode: 2),
    Patient(
        id: 3,
        name: "Bùi Văn Cường",
        phone: "0903333333",
        address: "Hà Nội",
        patientCode: 3),
    Patient(
        id: 4,
        name: "Lê Đơn",
        phone: "0904444444",
        address: "Huế",
        patientCode: 4),
    Patient(
        id: 5,
        name: "Lê Thị Huyền",
        phone: "0905555555",
        address: "Huế",
        patientCode: 5),
    Patient(
        id: 6,
        name: "Hoàng Thị Cẩm Nhung",
        phone: "0906666666",
        address: "Đà Nẵng",
        patientCode: 6),
    Patient(
        id: 7,
        name: "Hồ Văn Lâu",
        phone: "0907777777",
        address: "Huế",
        patientCode: 7),
    Patient(
        id: 8,
        name: "Hoàng Đình Phòng",
        phone: "0908888888",
        address: "Quảng Trị",
        patientCode: 8),
    Patient(
        id: 9,
        name: "Võ Văn Linh",
        phone: "0356589905",
        address: "Bình Định",
        patientCode: 9),
    Patient(
        id: 10,
        name: "Võ Duy Tứ",
        phone: "0789686756",
        address: "Quảng Trị",
        patientCode: 10),
    Patient(
        id: 11,
        name: "Huỳnh Đình Ngọc",
        phone: "0867546464",
        address: "Huế",
        patientCode: 11),
    Patient(
        id: 12,
        name: "Lê Thị Ngọc Thanh",
        phone: "0986765675",
        address: "Đà Nẵng",
        patientCode: 12),
    Patient(
        id: 13,
        name: "Dương Văn Thuận",
        phone: "0688978878",
        address: "Bình Định",
        patientCode: 13),
    Patient(
        id: 14,
        name: "Hoàng Quốc Tiến",
        phone: "0766778888",
        address: "Huế",
        patientCode: 14),
    Patient(
        id: 15,
        name: "Trần Quý",
        phone: "0787568775",
        address: "Nghệ An",
        patientCode: 15),
  ];

  // Lấy tất cả bệnh nhân
  static List<Patient> getAllPatients() {
    return List.from(_patients);
  }

  // Lấy bệnh nhân theo ID
  static Patient? getPatientById(int id) {
    try {
      return _patients.firstWhere((patient) => patient.id == id);
    } catch (e) {
      return null;
    }
  }

  // Lấy bệnh nhân theo mã bệnh nhân
  static Patient? getPatientByCode(int patientCode) {
    try {
      return _patients
          .firstWhere((patient) => patient.patientCode == patientCode);
    } catch (e) {
      return null;
    }
  }

  // Tìm kiếm bệnh nhân theo tên
  static List<Patient> searchPatientsByName(String keyword) {
    if (keyword.isEmpty) return getAllPatients();
    return _patients
        .where((patient) =>
            patient.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  // Lọc bệnh nhân theo địa chỉ
  static List<Patient> getPatientsByAddress(String address) {
    return _patients
        .where(
            (patient) => patient.address.toLowerCase() == address.toLowerCase())
        .toList();
  }

  // Lấy số lượng bệnh nhân
  static int getTotalPatients() {
    return _patients.length;
  }

  // Lấy danh sách các địa chỉ duy nhất
  static List<String> getAllAddresses() {
    return _patients.map((p) => p.address).toSet().toList();
  }

  // Thống kê số bệnh nhân theo địa chỉ
  static Map<String, int> getPatientStatisticsByAddress() {
    Map<String, int> stats = {};
    for (var patient in _patients) {
      stats[patient.address] = (stats[patient.address] ?? 0) + 1;
    }
    return stats;
  }
}
