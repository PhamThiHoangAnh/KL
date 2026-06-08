// lib/models/profile_model.dart
import 'package:flutter/material.dart';

class UserProfile {
  final String id;
  String fullName;
  String email;
  String phone;
  String address;
  String gender;
  DateTime birthDate;
  String avatarUrl;
  String role;

  // Thông tin chung
  String? bloodType;
  double? height;
  double? weight;
  List<String> allergies;

  // Bác sĩ
  int? departmentId;
  int? experienceYears;
  String? degree;
  String? specialty;
  String? hospital;
  String? certificate;
  double? rating;
  int? totalPatients;

  // Bệnh nhân
  String? medicalHistory;
  String? insuranceNumber;
  String? emergencyContact;
  String? emergencyPhone;

  // Admin fields
  String? department;
  String? position;
  String? adminLevel;
  String? accessRights;
  List<String>? permissions;
  DateTime? lastLogin;
  String? employeeCode;

  UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
    required this.gender,
    required this.birthDate,
    required this.role,
    this.avatarUrl = "",
    this.bloodType,
    this.height,
    this.weight,
    this.allergies = const [],
    this.departmentId,
    this.experienceYears,
    this.degree,
    this.specialty,
    this.hospital,
    this.certificate,
    this.rating,
    this.totalPatients,
    this.medicalHistory,
    this.insuranceNumber,
    this.emergencyContact,
    this.emergencyPhone,
    this.department,
    this.position,
    this.adminLevel,
    this.accessRights,
    this.permissions,
    this.lastLogin,
    this.employeeCode,
  });

  int get age {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  String get roleName {
    switch (role) {
      case "admin":
        return "Quản trị viên";
      case "bacsi":
        return "Bác sĩ";
      case "benhnhan":
        return "Bệnh nhân";
      default:
        return "Người dùng";
    }
  }

  Color get roleColor {
    switch (role) {
      case "admin":
        return Colors.deepPurple;
      case "bacsi":
        return Colors.blue;
      case "benhnhan":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  bool hasPermission(String permission) {
    if (adminLevel == "Super Admin") return true;
    return permissions?.contains(permission) ?? false;
  }

  bool get isSuperAdmin => adminLevel == "Super Admin";
  bool get isAdmin => adminLevel == "Admin";
  bool get isModerator => adminLevel == "Moderator";
  bool get isSupport => adminLevel == "Support";
}

class ProfileData {
  static UserProfile? _currentProfile;

  // ================= CURRENT PROFILE =================
  static void setCurrentProfile(UserProfile? profile) {
    _currentProfile = profile;
  }

  static UserProfile? getCurrentProfile() {
    return _currentProfile;
  }

  // ================= ADMIN =================
  static final List<UserProfile> _admins = [
    UserProfile(
      id: "admin1",
      fullName: "Phạm Thị Hoàng Anh",
      email: "anhp4218@gmail.com",
      phone: "0387384820",
      address: "Tầng 5, Tòa nhà Quản trị, 123 Đường Nguyễn Trãi, Thành Phố Huế",
      gender: "Nữ",
      birthDate: DateTime(2004, 10, 23),
      role: "admin",
      avatarUrl: "",
      adminLevel: "Super Admin",
      accessRights: "Toàn quyền hệ thống",
      permissions: [
        "Quản lý bác sĩ",
        "Quản lý bệnh nhân",
        "Quản lý lịch khám",
        "Quản lý thanh toán",
        "Xem báo cáo",
        "Xuất báo cáo",
        "Quản lý người dùng",
        "Cấu hình hệ thống",
        "Xem nhật ký",
        "Quản lý thông báo",
      ],
      lastLogin: DateTime.now(),
      employeeCode: "ADM001",
    ),
    UserProfile(
      id: "admin2",
      fullName: "Trần Thị Hà",
      email: "ha.tran@phongkham.com",
      phone: "0978123456",
      address: "Tầng 3, Tòa nhà Quản trị, 123 Đường Nguyễn Trãi, Thành Phố Huế",
      gender: "Nữ",
      birthDate: DateTime(1990, 8, 20),
      role: "admin",
      avatarUrl: "",
      department: "Phòng Quản trị Hệ thống",
      position: "Chuyên viên Quản trị",
      adminLevel: "Admin",
      accessRights: "Quản lý người dùng và báo cáo",
      permissions: [
        "Quản lý bác sĩ",
        "Quản lý bệnh nhân",
        "Xem báo cáo",
        "Xuất báo cáo",
      ],
      lastLogin: DateTime.now().subtract(const Duration(days: 1)),
      employeeCode: "ADM002",
    ),
    UserProfile(
      id: "admin3",
      fullName: "Lê Văn Hùng",
      email: "hung.le@phongkham.com",
      phone: "0909111222",
      address: "Tầng 2, Tòa nhà Quản trị, 123 Đường Nguyễn Trãi, Thành Phố Huế",
      gender: "Nữ",
      birthDate: DateTime(2004, 23, 10),
      role: "admin",
      avatarUrl: "",
      department: "Phòng Hỗ trợ Kỹ thuật",
      position: "Chuyên viên Hỗ trợ",
      adminLevel: "Support",
      accessRights: "Hỗ trợ người dùng",
      permissions: [
        "Xem báo cáo",
        "Quản lý thông báo",
        "Quản lý người dùng",
        "Quản lý thanh toán",
        "Quản lý lịch khám",
      ],
      lastLogin: DateTime.now().subtract(const Duration(hours: 5)),
      employeeCode: "ADM003",
    ),
  ];

  // ================= DOCTORS =================
  static final List<UserProfile> _doctors = [
    UserProfile(
      id: "bs1",
      fullName: "Trần Bá Hiếu",
      email: "tranbahieu@phongkham.com",
      phone: "0901111111",
      address: "TP.HCM",
      gender: "Nam",
      birthDate: DateTime(1980, 5, 15),
      role: "bacsi",
      specialty: "Tim Mạch",
      degree: "Tiến sĩ",
      experienceYears: 10,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.9,
      totalPatients: 1500,
      bloodType: "A",
    ),
    UserProfile(
      id: "bs2",
      fullName: "Lê Thanh Bình",
      email: "lethanhbinh@phongkham.com",
      phone: "0902222222",
      address: "TP.HCM",
      gender: "Nam",
      birthDate: DateTime(1982, 3, 10),
      role: "bacsi",
      specialty: "Tim Mạch",
      degree: "BSCKII",
      experienceYears: 8,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.8,
      totalPatients: 1200,
      bloodType: "B",
    ),
    UserProfile(
      id: "bs3",
      fullName: "Nguyễn Mậu Thực",
      email: "nguyenmauthuc@phongkham.com",
      phone: "0906666666",
      address: "TP.HCM",
      gender: "Nam",
      birthDate: DateTime(1978, 7, 20),
      role: "bacsi",
      specialty: "Y Học Cổ Truyền",
      degree: "Thạc sĩ",
      experienceYears: 5,
      hospital: "Bệnh viện Y học Cổ truyền Huế",
      rating: 4.7,
      totalPatients: 800,
      bloodType: "O",
    ),
    UserProfile(
      id: "bs4",
      fullName: "Nguyễn Thành Nam",
      email: "nguyenthanhnam@phongkham.com",
      phone: "0909999999",
      address: "TP.HCM",
      gender: "Nam",
      birthDate: DateTime(1975, 11, 8),
      role: "bacsi",
      specialty: "Nhi Khoa",
      degree: "Tiến sĩ",
      experienceYears: 10,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.9,
      totalPatients: 2000,
      bloodType: "AB",
    ),
    UserProfile(
      id: "bs5",
      fullName: "Lê Công Định",
      email: "lecongdinh@phongkham.com",
      phone: "0912222222",
      address: "TP.HCM",
      gender: "Nam",
      birthDate: DateTime(1979, 4, 12),
      role: "bacsi",
      specialty: "Tai Mũi Họng",
      degree: "Tiến sĩ",
      experienceYears: 10,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.8,
      totalPatients: 1300,
      bloodType: "A",
    ),
    UserProfile(
      id: "bs6",
      fullName: "Đồng Văn Thành",
      email: "dongvanthanh@phongkham.com",
      phone: "0915555555",
      address: "TP.HCM",
      gender: "Nam",
      birthDate: DateTime(1980, 9, 25),
      role: "bacsi",
      specialty: "Nội Tổng Hợp",
      degree: "Tiến sĩ",
      experienceYears: 7,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.7,
      totalPatients: 1100,
      bloodType: "B",
    ),
    UserProfile(
      id: "bs7",
      fullName: "Vũ Kim Chi",
      email: "vukimchi@phongkham.com",
      phone: "0903333333",
      address: "Đà Nẵng",
      gender: "Nữ",
      birthDate: DateTime(1985, 12, 10),
      role: "bacsi",
      specialty: "Tim Mạch",
      degree: "Tiến sĩ",
      experienceYears: 7,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.8,
      totalPatients: 900,
      bloodType: "O",
    ),
    UserProfile(
      id: "bs8",
      fullName: "Phạm Trần Linh",
      email: "phamtranlinh@phongkham.com",
      phone: "0904444444",
      address: "Đà Nẵng",
      gender: "Nữ",
      birthDate: DateTime(1987, 6, 18),
      role: "bacsi",
      specialty: "Tim Mạch",
      degree: "BSCKII",
      experienceYears: 7,
      hospital: "Bệnh viện Đa khoa Trung ương Huế",
      rating: 4.6,
      totalPatients: 850,
      bloodType: "B",
    ),
  ];

  // ================= PATIENTS =================
  static final List<UserProfile> _patients = [
    UserProfile(
      id: "bn1",
      fullName: "Nguyễn Văn An",
      email: "nguyenvanan@email.com",
      phone: "0909999999",
      address: "Huế",
      gender: "Nam",
      birthDate: DateTime(1995, 5, 15),
      role: "benhnhan",
      medicalHistory: "Cao huyết áp",
      bloodType: "O",
      height: 170,
      weight: 65,
      allergies: ["Hải sản"],
      insuranceNumber: "BH001",
      emergencyContact: "Nguyễn Thị Lan",
      emergencyPhone: "0988888888",
    ),
    UserProfile(
      id: "bn2",
      fullName: "Trần Thị Thanh Bình",
      email: "tranthanhbinh@email.com",
      phone: "0902222222",
      address: "Đà Nẵng",
      gender: "Nữ",
      birthDate: DateTime(1990, 8, 20),
      role: "benhnhan",
      medicalHistory: "Tiểu đường type 2",
      bloodType: "A",
      height: 162,
      weight: 55,
      allergies: ["Thuốc kháng sinh"],
      insuranceNumber: "BH002",
      emergencyContact: "Trần Văn Bình",
      emergencyPhone: "0977777777",
    ),
    UserProfile(
      id: "bn3",
      fullName: "Lê Thị Huyền",
      email: "lethihuyen@email.com",
      phone: "0905555555",
      address: "Huế",
      gender: "Nữ",
      birthDate: DateTime(1988, 7, 25),
      role: "benhnhan",
      medicalHistory: "Viêm xoang mãn tính",
      bloodType: "B",
      height: 158,
      weight: 52,
      allergies: ["Phấn hoa"],
      insuranceNumber: "BH003",
      emergencyContact: "Lê Văn Hùng",
      emergencyPhone: "0966666666",
    ),
    UserProfile(
      id: "bn4",
      fullName: "Võ Văn Linh",
      email: "vovanlinh@email.com",
      phone: "0356589905",
      address: "Bình Định",
      gender: "Nam",
      birthDate: DateTime(1998, 6, 12),
      role: "benhnhan",
      medicalHistory: "Hen suyễn",
      bloodType: "AB",
      height: 175,
      weight: 68,
      allergies: ["Bụi", "Lông động vật"],
      insuranceNumber: "BH004",
      emergencyContact: "Võ Thị Mai",
      emergencyPhone: "0985555555",
    ),
    UserProfile(
      id: "bn5",
      fullName: "Dương Văn Thuận",
      email: "duongvanthuan@email.com",
      phone: "0688978878",
      address: "Bình Định",
      gender: "Nam",
      birthDate: DateTime(1970, 4, 7),
      role: "benhnhan",
      medicalHistory: "Tim mạch",
      bloodType: "O",
      height: 168,
      weight: 72,
      allergies: [],
      insuranceNumber: "BH005",
      emergencyContact: "Dương Thị Hoa",
      emergencyPhone: "0974444444",
    ),
    UserProfile(
      id: "bn6",
      fullName: "Bùi Văn Cường",
      email: "buivancuong@email.com",
      phone: "0903333333",
      address: "Hà Nội",
      gender: "Nam",
      birthDate: DateTime(1978, 3, 10),
      role: "benhnhan",
      medicalHistory: "Viêm loét dạ dày",
      bloodType: "A",
      height: 172,
      weight: 70,
      allergies: ["Đồ cay nóng"],
      insuranceNumber: "BH006",
      emergencyContact: "Bùi Thị Hoa",
      emergencyPhone: "0973333333",
    ),
    UserProfile(
      id: "bn7",
      fullName: "Hoàng Thị Cẩm Nhung",
      email: "hoangthicamnhung@email.com",
      phone: "0906666666",
      address: "Đà Nẵng",
      gender: "Nữ",
      birthDate: DateTime(1992, 4, 18),
      role: "benhnhan",
      medicalHistory: "Thiếu máu",
      bloodType: "O",
      height: 160,
      weight: 50,
      allergies: [],
      insuranceNumber: "BH007",
      emergencyContact: "Hoàng Văn Nam",
      emergencyPhone: "0982222222",
    ),
    UserProfile(
      id: "bn8",
      fullName: "Hồ Văn Lâu",
      email: "hovanlau@email.com",
      phone: "0907777777",
      address: "Huế",
      gender: "Nam",
      birthDate: DateTime(1980, 11, 30),
      role: "benhnhan",
      medicalHistory: "Thoái hóa cột sống",
      bloodType: "B",
      height: 165,
      weight: 68,
      allergies: [],
      insuranceNumber: "BH008",
      emergencyContact: "Hồ Thị Sen",
      emergencyPhone: "0971111111",
    ),
  ];

  // ================= GET PROFILE =================
  static UserProfile? getProfileByUsername(String username) {
    // ADMIN
    if (username == "admin" ||
        username == "quanly" ||
        username == "nguyenquantri") {
      return _admins.firstWhere(
          (a) => a.fullName.toLowerCase().contains("nguyễn quản trị"));
    }

    // DOCTORS
    for (var doctor in _doctors) {
      final compare = doctor.fullName.toLowerCase().replaceAll(" ", "");
      if (compare == username.toLowerCase()) {
        return doctor;
      }
    }

    // PATIENTS
    for (var patient in _patients) {
      final compare = patient.fullName.toLowerCase().replaceAll(" ", "");
      if (compare == username.toLowerCase()) {
        return patient;
      }
    }

    return null;
  }

  // ================= GET PROFILE BY ID =================
  static UserProfile? getProfileById(String id) {
    for (var admin in _admins) {
      if (admin.id == id) return admin;
    }
    for (var doctor in _doctors) {
      if (doctor.id == id) return doctor;
    }
    for (var patient in _patients) {
      if (patient.id == id) return patient;
    }
    return null;
  }

  // ================= GET LISTS =================
  static List<UserProfile> getAllAdminsProfile() {
    return _admins;
  }

  static List<UserProfile> getAllDoctorsProfile() {
    return _doctors;
  }

  static List<UserProfile> getAllPatientsProfile() {
    return _patients;
  }

  static List<UserProfile> getAllUsers() {
    return [..._admins, ..._doctors, ..._patients];
  }

  // ================= GET ADMIN =================
  static UserProfile getAdminProfile() {
    return _admins.first;
  }

  // ================= UPDATE PROFILE =================
  static Future<void> updateProfile(UserProfile updatedProfile) async {
    _currentProfile = updatedProfile;

    // Update admin
    for (int i = 0; i < _admins.length; i++) {
      if (_admins[i].id == updatedProfile.id) {
        _admins[i] = updatedProfile;
        return;
      }
    }

    // Update doctor
    for (int i = 0; i < _doctors.length; i++) {
      if (_doctors[i].id == updatedProfile.id) {
        _doctors[i] = updatedProfile;
        return;
      }
    }

    // Update patient
    for (int i = 0; i < _patients.length; i++) {
      if (_patients[i].id == updatedProfile.id) {
        _patients[i] = updatedProfile;
        return;
      }
    }
  }
}
