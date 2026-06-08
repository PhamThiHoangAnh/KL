import 'package:flutter/material.dart';
import 'menu_doctor.dart';
import 'menu_specialty.dart';
import 'menu_booking.dart';
import 'menu_history.dart';
import 'menu_support.dart';

class TopMenu extends StatelessWidget {
  const TopMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        shrinkWrap: true,
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.2,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          MenuDoctor(),
          MenuSpecialty(),
          MenuBooking(),
          MenuHistory(),
          MenuSupport(),
        ],
      ),
    );
  }
}
