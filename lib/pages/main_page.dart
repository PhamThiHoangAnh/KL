import 'package:flutter/material.dart';
import 'package:khambenh/pages/specialty_page.dart';
import '../widgets/menu_item.dart';
import 'home/home_page.dart';
import 'doctor/doctor_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomePage(),
    const DoctorPage(),
    const SpecialtyPage(),
    const Center(child: Text("Phòng khám")),
    const Center(child: Text("Gói khám")),
    const Center(child: Text("Tin tức")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TopMenu(
            selectedIndex: currentIndex,
            onMenuSelected: (index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          Expanded(
            child: pages[currentIndex],
          ),
        ],
      ),
    );
  }
}
