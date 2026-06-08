// lib/pages/admin/admin_data.dart
import 'package:flutter/material.dart';

class UserAccount {
  int id;
  String username;
  String password;
  String role;
  bool isActive;
  DateTime createdAt;

  UserAccount({
    required this.id,
    required this.username,
    required this.password,
    required this.role,
    this.isActive = true,
    required this.createdAt,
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

class AccountDatabase {
  static List<UserAccount> _accounts = [];
  static int _nextId = 49;

  static void initData() {
    if (_accounts.isNotEmpty) return;

    _accounts = [
      // Admin
      UserAccount(
        id: 1,
        username: "admin",
        password: "123",
        role: "admin",
        isActive: true,
        createdAt: DateTime(2024, 1, 1),
      ),
      UserAccount(
        id: 2,
        username: "quanly",
        password: "123",
        role: "admin",
        isActive: true,
        createdAt: DateTime(2024, 1, 1),
      ),
      // ... thêm các bác sĩ và bệnh nhân khác
    ];
  }

  static List<UserAccount> getAllAccounts() => _accounts;

  static List<UserAccount> getAdmins() =>
      _accounts.where((a) => a.role == "admin").toList();
}
