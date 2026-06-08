import 'package:flutter/material.dart';
import 'package:khambenh/pages/booking/booking_page.dart';
import 'package:khambenh/routes/app_routes.dart';

class MenuBooking extends StatelessWidget {
  const MenuBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return MenuItem(
      icon: Icons.calendar_today,
      title: "Đặt lịch",
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BookingPage()),
        );
      },
    );
  }
}
