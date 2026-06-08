import 'package:flutter/material.dart';
import 'package:khambenh/pages/support/support_page.dart';
import 'package:khambenh/routes/app_routes.dart';

class MenuSupport extends StatelessWidget {
  const MenuSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return MenuItem(
      icon: Icons.support_agent,
      title: "Tư vấn",
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SupportPage()),
        );
      },
    );
  }
}
