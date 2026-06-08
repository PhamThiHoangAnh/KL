// lib/main.dart
import 'package:flutter/material.dart';
import 'package:khambenh/models/appointment_service.dart';
import 'package:khambenh/pages/home/home_page.dart';
import 'package:khambenh/services/auth_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Khởi tạo tất cả dữ liệu
  // AuthService.initData(); // removed because initData is not defined on AuthService
  AppointmentService.initData();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediBook - Đặt lịch khám',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}
