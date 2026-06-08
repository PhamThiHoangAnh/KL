import 'package:flutter/material.dart';
import 'package:khambenh/pages/history/history_page.dart';
import 'package:khambenh/routes/app_routes.dart';

class MenuHistory extends StatelessWidget {
  const MenuHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return MenuItem(
      icon: Icons.history,
      title: "Lịch sử",
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HistoryPage()),
        );
      },
    );
  }
}
