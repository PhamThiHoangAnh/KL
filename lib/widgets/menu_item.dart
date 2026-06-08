import 'package:flutter/material.dart';
import 'package:khambenh/pages/auth/login_page.dart';
import 'package:khambenh/pages/auth/register_page.dart';

class TopMenu extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onMenuSelected;

  const TopMenu({
    super.key,
    required this.selectedIndex,
    required this.onMenuSelected,
  });

  static const Color primaryBlue = Color(0xFF007BFF);
  static const Color darkBlue = Color(0xFF1A2B42);

  final List<String> menuItems = const [
    "Trang chủ",
    "Bác sĩ",
    "Bệnh viện",
    "Phòng khám",
    "Gói khám",
    "Tin tức"
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔵 TOP BAR
        Container(
          color: darkBlue,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
          child: const Row(
            children: [
              Icon(Icons.phone_android, color: Colors.amber, size: 16),
              SizedBox(width: 5),
              Text("08888.88.368",
                  style: TextStyle(color: Colors.white, fontSize: 13)),
              SizedBox(width: 30),
              Icon(Icons.email_outlined, color: Colors.amber, size: 16),
              SizedBox(width: 5),
              Text("datlichtructuyen@gmail.com",
                  style: TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ),

        // ⚪ NAV BAR
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
          child: Row(
            children: [
              const Text(
                "Đặt lịch khám bệnh trực tuyến",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: primaryBlue,
                ),
              ),

              const Spacer(),

              // 📌 MENU ITEMS
              ...List.generate(menuItems.length, (index) {
                final isSelected = selectedIndex == index;

                return Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: InkWell(
                    onTap: () => onMenuSelected(index),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          menuItems[index],
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSelected ? primaryBlue : darkBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 2,
                          width: isSelected ? 20 : 0,
                          color: primaryBlue,
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(width: 20),

              // 🔽 Dropdown
              PopupMenuButton<String>(
                child: const Text("Hướng dẫn khám"),
                itemBuilder: (context) => const [
                  PopupMenuItem(
                      value: "lichsu", child: Text("Lịch sử phát triển")),
                  PopupMenuItem(
                      value: "chuyenkhoa", child: Text("Chuyên khoa")),
                ],
              ),

              const SizedBox(width: 30),

              // 🔐 LOGIN / REGISTER (GÓC PHẢI)
              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Đăng nhập",
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                    ),
                    child: const Text("Đăng ký"),
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
