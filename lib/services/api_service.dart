// lib/services/auth_service.dart
import 'package:flutter/material.dart';

class UserAccount {
  String uid;
  String username;
  String email;
  String role;
  String fullName;
  String? specialty;
  String? phone;
  String? address;
  bool isActive;
  DateTime createdAt;
  DateTime lastLogin;

  UserAccount({
    required this.uid,
    required this.username,
    required this.email,
    required this.role,
    required this.fullName,
    this.specialty,
    this.phone,
    this.address,
    this.isActive = true,
    required this.createdAt,
    required this.lastLogin,
  });

  String get roleName {
    switch (role) {
      case "admin":
        return "Quản trị viên";
      case "bacsi":
        return "Bác sĩ";
      case "benhnhan":
        return "Bệnh nhân";
      default:
        return "Khác";
    }
  }

  Color get roleColor {
    switch (role) {
      case "admin":
        return Colors.red;
      case "bacsi":
        return Colors.blue;
      case "benhnhan":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

class AuthService {
  static List<UserAccount> _accounts = [];
  static UserAccount? _currentUser;

  static void initData() {
    _accounts = [
      // ==================== ADMIN ====================
      UserAccount(
        uid: "1",
        username: "admin",
        email: "admin@hospital.com",
        role: "admin",
        fullName: "Quản trị viên",
        phone: "19001234",
        address: "TP.HCM",
        createdAt: DateTime(2024, 1, 1),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "2",
        username: "quanly",
        email: "quanly@hospital.com",
        role: "admin",
        fullName: "Quản lý phòng khám",
        phone: "19001235",
        address: "Huế",
        createdAt: DateTime(2024, 1, 1),
        lastLogin: DateTime.now(),
      ),

      // ==================== BÁC SĨ (16 bác sĩ) ====================
      UserAccount(
        uid: "3",
        username: "tranbahieu",
        email: "hieu@hospital.com",
        role: "bacsi",
        fullName: "Trần Bá Hiếu",
        specialty: "Tim Mạch",
        phone: "0901111111",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "4",
        username: "lethanhbinh",
        email: "binh@hospital.com",
        role: "bacsi",
        fullName: "Lê Thanh Bình",
        specialty: "Tim Mạch",
        phone: "0902222222",
        address: "Đà Nẵng",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "5",
        username: "vukimchi",
        email: "chi@hospital.com",
        role: "bacsi",
        fullName: "Vũ Kim Chi",
        specialty: "Tim Mạch",
        phone: "0903333333",
        address: "Hà Nội",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "6",
        username: "phamtranlinh",
        email: "linh@hospital.com",
        role: "bacsi",
        fullName: "Phạm Trần Linh",
        specialty: "Tim Mạch",
        phone: "0904444444",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "7",
        username: "nguyenthihoa",
        email: "hoa@hospital.com",
        role: "bacsi",
        fullName: "Nguyễn Thị Hoa",
        specialty: "Tim Mạch",
        phone: "0905555555",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "8",
        username: "nguyenmauthuc",
        email: "thuc@hospital.com",
        role: "bacsi",
        fullName: "Nguyễn Mậu Thực",
        specialty: "Y học cổ truyền",
        phone: "0906666666",
        address: "Đà Nẵng",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "9",
        username: "nguyenminhtrang",
        email: "trang@hospital.com",
        role: "bacsi",
        fullName: "Nguyễn Minh Trang",
        specialty: "Y học cổ truyền",
        phone: "0907777777",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "10",
        username: "phamphuongdong",
        email: "dong@hospital.com",
        role: "bacsi",
        fullName: "Phạm Phương Đông",
        specialty: "Y học cổ truyền",
        phone: "0908888888",
        address: "Quảng Trị",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "11",
        username: "nguyenthanhnam",
        email: "nam@hospital.com",
        role: "bacsi",
        fullName: "Nguyễn Thành Nam",
        specialty: "Nhi khoa",
        phone: "0909999999",
        address: "Bình Định",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "12",
        username: "phamcongkhac",
        email: "khac@hospital.com",
        role: "bacsi",
        fullName: "Phạm Công Khắc",
        specialty: "Nhi khoa",
        phone: "0910000000",
        address: "Quảng Trị",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "13",
        username: "lesyhung",
        email: "hung@hospital.com",
        role: "bacsi",
        fullName: "Lê Sỹ Hùng",
        specialty: "Nhi khoa",
        phone: "0911111111",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "14",
        username: "lecongdinh",
        email: "dinh@hospital.com",
        role: "bacsi",
        fullName: "Lê Công Định",
        specialty: "Tai mũi họng",
        phone: "0912222222",
        address: "Đà Nẵng",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "15",
        username: "vutrungluong",
        email: "luong@hospital.com",
        role: "bacsi",
        fullName: "Vũ Trung Lương",
        specialty: "Tai mũi họng",
        phone: "0913333333",
        address: "Bình Định",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "16",
        username: "daotrungdung",
        email: "dung@hospital.com",
        role: "bacsi",
        fullName: "Đào Trung Dũng",
        specialty: "Tai mũi họng",
        phone: "0914444444",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "17",
        username: "dongvanthanh",
        email: "thanh@hospital.com",
        role: "bacsi",
        fullName: "Đồng Văn Thành",
        specialty: "Nội tổng hợp",
        phone: "0915555555",
        address: "Nghệ An",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "18",
        username: "daohunghanh",
        email: "hanh@hospital.com",
        role: "bacsi",
        fullName: "Đào Hùng Hạnh",
        specialty: "Nội tổng hợp",
        phone: "0916666666",
        address: "Huế",
        createdAt: DateTime(2024, 1, 10),
        lastLogin: DateTime.now(),
      ),

      // ==================== BỆNH NHÂN (15 bệnh nhân) ====================
      UserAccount(
        uid: "19",
        username: "nguyenvanan",
        email: "an@email.com",
        role: "benhnhan",
        fullName: "Nguyễn Văn An",
        phone: "0901111111",
        address: "Huế",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "20",
        username: "tranthithanhbinh",
        email: "binh@email.com",
        role: "benhnhan",
        fullName: "Trần Thị Thanh Bình",
        phone: "0902222222",
        address: "Đà Nẵng",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "21",
        username: "buivancuong",
        email: "cuong@email.com",
        role: "benhnhan",
        fullName: "Bùi Văn Cường",
        phone: "0903333333",
        address: "Hà Nội",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "22",
        username: "ledon",
        email: "don@email.com",
        role: "benhnhan",
        fullName: "Lê Đơn",
        phone: "0904444444",
        address: "Huế",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "23",
        username: "lethihuyen",
        email: "huyen@email.com",
        role: "benhnhan",
        fullName: "Lê Thị Huyền",
        phone: "0905555555",
        address: "Huế",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "24",
        username: "hoangthicamnhung",
        email: "nhung@email.com",
        role: "benhnhan",
        fullName: "Hoàng Thị Cẩm Nhung",
        phone: "0906666666",
        address: "Đà Nẵng",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "25",
        username: "hovanlau",
        email: "lau@email.com",
        role: "benhnhan",
        fullName: "Hồ Văn Lâu",
        phone: "0907777777",
        address: "Huế",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "26",
        username: "hoangdinhphong",
        email: "phong@email.com",
        role: "benhnhan",
        fullName: "Hoàng Đình Phòng",
        phone: "0908888888",
        address: "Quảng Trị",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "27",
        username: "vovanlinh",
        email: "linh@email.com",
        role: "benhnhan",
        fullName: "Võ Văn Linh",
        phone: "0356589905",
        address: "Bình Định",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "28",
        username: "voduy tu",
        email: "tu@email.com",
        role: "benhnhan",
        fullName: "Võ Duy Tứ",
        phone: "0789686756",
        address: "Quảng Trị",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "29",
        username: "huynhdinhngoc",
        email: "ngoc@email.com",
        role: "benhnhan",
        fullName: "Huỳnh Đình Ngọc",
        phone: "0867546464",
        address: "Huế",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "30",
        username: "lethingocthanh",
        email: "thanh@email.com",
        role: "benhnhan",
        fullName: "Lê Thị Ngọc Thanh",
        phone: "0986765675",
        address: "Đà Nẵng",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "31",
        username: "duongvanthuan",
        email: "thuan@email.com",
        role: "benhnhan",
        fullName: "Dương Văn Thuận",
        phone: "0688978878",
        address: "Bình Định",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "32",
        username: "hoangquoctien",
        email: "tien@email.com",
        role: "benhnhan",
        fullName: "Hoàng Quốc Tiến",
        phone: "0766778888",
        address: "Huế",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
      UserAccount(
        uid: "33",
        username: "tranquy",
        email: "quy@email.com",
        role: "benhnhan",
        fullName: "Trần Quý",
        phone: "0787568775",
        address: "Nghệ An",
        createdAt: DateTime(2024, 1, 5),
        lastLogin: DateTime.now(),
      ),
    ];
  }

  static List<UserAccount> getAllAccounts() => _accounts;

  static List<UserAccount> getDoctors() {
    return _accounts.where((a) => a.role == "bacsi").toList();
  }

  static List<UserAccount> getPatients() {
    return _accounts.where((a) => a.role == "benhnhan").toList();
  }

  static List<UserAccount> getAdmins() {
    return _accounts.where((a) => a.role == "admin").toList();
  }

  static UserAccount? login(String username, String password) {
    // Mật khẩu mặc định là "123" cho tất cả tài khoản
    if (password != "123") return null;

    try {
      final user = _accounts.firstWhere(
        (account) => account.username == username,
      );
      _currentUser = user;
      return user;
    } catch (e) {
      return null;
    }
  }

  static UserAccount? getCurrentUser() {
    return _currentUser;
  }

  static Future<UserAccount?> fetchCurrentUser() async {
    // Trong bản local, chỉ trả về current user
    return _currentUser;
  }

  static void logout() {
    _currentUser = null;
  }

  static bool isUsernameExist(String username) {
    return _accounts.any((account) => account.username == username);
  }

  static bool isEmailExist(String email) {
    return _accounts.any((account) => account.email == email);
  }

  static void register({
    required String username,
    required String email,
    required String password,
    required String fullName,
    String? phone,
    String role = "benhnhan",
  }) {
    final newUser = UserAccount(
      uid: (_accounts.length + 1).toString(),
      username: username,
      email: email,
      role: role,
      fullName: fullName,
      phone: phone,
      createdAt: DateTime.now(),
      lastLogin: DateTime.now(),
    );
    _accounts.add(newUser);
  }
}
