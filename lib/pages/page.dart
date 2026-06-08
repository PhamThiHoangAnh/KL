import 'package:flutter/material.dart';

abstract class Page extends StatelessWidget {
  const Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Trang chủ"));
  }
}
