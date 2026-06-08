// lib/services/auth_service.dart
import 'package:flutter/material.dart';

class UserAccount {
  final String username;
  final String password;
  final String fullName;
  final String role;
  final String roleName;
  final Color roleColor;
  final String? specialty;
  final String email;
  final String phone;
  final String? address;

  UserAccount({
    required this.username,
    required this.password,
    required this.fullName,
    required this.role,
    required this.roleName,
    required this.roleColor,
    this.specialty,
    this.email = "",
    this.phone = "",
    this.address,
  });
}

class AuthService {
  static UserAccount? _currentUser;

  static final List<UserAccount> _users = [
    // ==================== ADMIN ====================
    UserAccount(
      username: "admin",
      password: "123",
      fullName: "Quản trị viên",
      role: "admin",
      roleName: "Quản trị viên",
      roleColor: Colors.red,
      email: "admin@hospital.com",
      phone: "0900000000",
    ),
    UserAccount(
      username: "quanly",
      password: "123",
      fullName: "Quản lý hệ thống",
      role: "admin",
      roleName: "Quản trị viên",
      roleColor: Colors.red,
      email: "quanly@hospital.com",
      phone: "0900000001",
    ),

    // ==================== BÁC SĨ ====================
    // Tim mạch
    UserAccount(
      username: "tranbahieu",
      password: "123",
      fullName: "Trần Bá Hiếu",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tim mạch",
      email: "hieu@hospital.com",
      phone: "0912345678",
    ),
    UserAccount(
      username: "lethanhbinh",
      password: "123",
      fullName: "Lê Thanh Bình",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tim mạch",
      email: "binh@hospital.com",
      phone: "0912345679",
    ),
    UserAccount(
      username: "vukimchi",
      password: "123",
      fullName: "Vũ Kim Chi",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tim mạch",
      email: "chi@hospital.com",
      phone: "0912345680",
    ),
    UserAccount(
      username: "phamtranlinh",
      password: "123",
      fullName: "Phạm Trần Linh",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tim mạch",
      email: "linh@hospital.com",
      phone: "0912345681",
    ),
    UserAccount(
      username: "nguyenthihoa",
      password: "123",
      fullName: "Nguyễn Thị Hoa",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tim mạch",
      email: "hoa@hospital.com",
      phone: "0912345682",
    ),

    // Y học cổ truyền
    UserAccount(
      username: "nguyenmauthuc",
      password: "123",
      fullName: "Nguyễn Mậu Thực",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Y học cổ truyền",
      email: "thuc@hospital.com",
      phone: "0912345683",
    ),
    UserAccount(
      username: "nguyenminhtrang",
      password: "123",
      fullName: "Nguyễn Minh Trang",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Y học cổ truyền",
      email: "trang@hospital.com",
      phone: "0912345684",
    ),
    UserAccount(
      username: "phamphuongdong",
      password: "123",
      fullName: "Phạm Phương Đông",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Y học cổ truyền",
      email: "dong@hospital.com",
      phone: "0912345685",
    ),

    // Nhi khoa
    UserAccount(
      username: "nguyenthanhnam",
      password: "123",
      fullName: "Nguyễn Thành Nam",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Nhi khoa",
      email: "nam@hospital.com",
      phone: "0912345686",
    ),
    UserAccount(
      username: "phamcongkhac",
      password: "123",
      fullName: "Phạm Công Khắc",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Nhi khoa",
      email: "khac@hospital.com",
      phone: "0912345687",
    ),
    UserAccount(
      username: "lesyhung",
      password: "123",
      fullName: "Lê Sỹ Hùng",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Nhi khoa",
      email: "hung@hospital.com",
      phone: "0912345688",
    ),

    // Tai mũi họng
    UserAccount(
      username: "lecongdinh",
      password: "123",
      fullName: "Lê Công Định",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tai mũi họng",
      email: "dinh@hospital.com",
      phone: "0912345689",
    ),
    UserAccount(
      username: "vutrungluong",
      password: "123",
      fullName: "Vũ Trung Lương",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tai mũi họng",
      email: "luong@hospital.com",
      phone: "0912345690",
    ),
    UserAccount(
      username: "daotrungdung",
      password: "123",
      fullName: "Đào Trung Dũng",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Tai mũi họng",
      email: "dung@hospital.com",
      phone: "0912345691",
    ),

    // Nội tổng hợp
    UserAccount(
      username: "dongvanthanh",
      password: "123",
      fullName: "Đồng Văn Thành",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Nội tổng hợp",
      email: "thanh@hospital.com",
      phone: "0912345692",
    ),
    UserAccount(
      username: "daohunghanh",
      password: "123",
      fullName: "Đào Hùng Hạnh",
      role: "bacsi",
      roleName: "Bác sĩ",
      roleColor: Colors.blue,
      specialty: "Nội tổng hợp",
      email: "hanh@hospital.com",
      phone: "0912345693",
    ),

    // ==================== BỆNH NHÂN ====================
    UserAccount(
      username: "nguyenvanan",
      password: "123",
      fullName: "Nguyễn Văn An",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "an@email.com",
      phone: "0901111111",
      address: "Huế",
    ),
    UserAccount(
      username: "tranthithanhbinh",
      password: "123",
      fullName: "Trần Thị Thanh Bình",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "binh@email.com",
      phone: "0902222222",
      address: "Đà Nẵng",
    ),
    UserAccount(
      username: "buivancuong",
      password: "123",
      fullName: "Bùi Văn Cường",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "cuong@email.com",
      phone: "0903333333",
      address: "Hà Nội",
    ),
    UserAccount(
      username: "ledon",
      password: "123",
      fullName: "Lê Đơn",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "don@email.com",
      phone: "0904444444",
      address: "Huế",
    ),
    UserAccount(
      username: "lethihuyen",
      password: "123",
      fullName: "Lê Thị Huyền",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "huyen@email.com",
      phone: "0905555555",
      address: "Huế",
    ),
    UserAccount(
      username: "hoangthicamnhung",
      password: "123",
      fullName: "Hoàng Thị Cẩm Nhung",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "nhung@email.com",
      phone: "0906666666",
      address: "Đà Nẵng",
    ),
    UserAccount(
      username: "hovanlau",
      password: "123",
      fullName: "Hồ Văn Lâu",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "lau@email.com",
      phone: "0907777777",
      address: "Huế",
    ),
    UserAccount(
      username: "hoangdinhphong",
      password: "123",
      fullName: "Hoàng Đình Phòng",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "phong@email.com",
      phone: "0908888888",
      address: "Quảng Trị",
    ),
    UserAccount(
      username: "vovanlinh",
      password: "123",
      fullName: "Võ Văn Linh",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "linh@email.com",
      phone: "0356589905",
      address: "Bình Định",
    ),
    UserAccount(
      username: "voduy tu",
      password: "123",
      fullName: "Võ Duy Tứ",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "tu@email.com",
      phone: "0789686756",
      address: "Quảng Trị",
    ),
    UserAccount(
      username: "huynhdinhngoc",
      password: "123",
      fullName: "Huỳnh Đình Ngọc",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "ngoc@email.com",
      phone: "0867546464",
      address: "Huế",
    ),
    UserAccount(
      username: "lethingocthanh",
      password: "123",
      fullName: "Lê Thị Ngọc Thanh",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "thanh@email.com",
      phone: "0986765675",
      address: "Đà Nẵng",
    ),
    UserAccount(
      username: "duongvanthuan",
      password: "123",
      fullName: "Dương Văn Thuận",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "thuan@email.com",
      phone: "0688978878",
      address: "Bình Định",
    ),
    UserAccount(
      username: "hoangquoctien",
      password: "123",
      fullName: "Hoàng Quốc Tiến",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "tien@email.com",
      phone: "0766778888",
      address: "Huế",
    ),
    UserAccount(
      username: "tranquy",
      password: "123",
      fullName: "Trần Quý",
      role: "benhnhan",
      roleName: "Bệnh nhân",
      roleColor: Colors.green,
      email: "quy@email.com",
      phone: "0787568775",
      address: "Nghệ An",
    ),
  ];

  // ================= LOGIN =================
  static UserAccount? login(String username, String password) {
    final u = username.trim().toLowerCase();
    final p = password.trim();

    print("=== LOGIN DEBUG ===");
    print("Username nhập: '$u'");
    print("Password nhập: '$p'");

    try {
      final user = _users.firstWhere(
        (e) => e.username.trim().toLowerCase() == u && e.password.trim() == p,
      );

      _currentUser = user;
      print("✅ LOGIN SUCCESS: ${user.username} (${user.role})");
      return user;
    } catch (e) {
      print("❌ LOGIN FAILED - Không tìm thấy user");
      return null;
    }
  }

  // ================= LOGOUT =================
  static void logout() {
    _currentUser = null;
    print("👋 Đã đăng xuất");
  }

  static UserAccount? getCurrentUser() => _currentUser;

  static bool isLoggedIn() => _currentUser != null;

  static List<UserAccount> getAllUsers() => _users;

  static List<UserAccount> getAdmins() =>
      _users.where((e) => e.role == "admin").toList();

  static List<UserAccount> getDoctors() =>
      _users.where((e) => e.role == "bacsi").toList();

  static List<UserAccount> getPatients() =>
      _users.where((e) => e.role == "benhnhan").toList();
}
