import 'package:flutter/material.dart';

class ChuyenKhoaModel {
  final String id;
  final String tenChuyenKhoa;
  final IconData icon;

  ChuyenKhoaModel({
    required this.id,
    required this.tenChuyenKhoa,
    required this.icon,
  });
}

class MenuSpecialty extends StatelessWidget {
  const MenuSpecialty({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu chuyên khoa
    List<ChuyenKhoaModel> dsChuyenKhoa = [
      ChuyenKhoaModel(
        id: "1",
        tenChuyenKhoa: "Khoa Tim Mạch",
        icon: Icons.favorite,
      ),
      ChuyenKhoaModel(
        id: "2",
        tenChuyenKhoa: "Khoa Y Học Cổ Truyền",
        icon: Icons.spa,
      ),
      ChuyenKhoaModel(
        id: "3",
        tenChuyenKhoa: "Khoa Nhi",
        icon: Icons.child_care,
      ),
      ChuyenKhoaModel(
        id: "4",
        tenChuyenKhoa: "Khoa Tai Mũi Họng",
        icon: Icons.hearing,
      ),
      ChuyenKhoaModel(
        id: "5",
        tenChuyenKhoa: "Khoa Nội Tổng Quát",
        icon: Icons.local_hospital,
      ),
      ChuyenKhoaModel(
        id: "6",
        tenChuyenKhoa: "Khoa Ung Bướu",
        icon: Icons.health_and_safety,
      ),
      ChuyenKhoaModel(
        id: "7",
        tenChuyenKhoa: "Khoa Chuẩn Đoán Hình Ảnh",
        icon: Icons.image,
      ),
      ChuyenKhoaModel(
        id: "8",
        tenChuyenKhoa: "Khoa Khám Bệnh",
        icon: Icons.medical_services,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Danh sách chuyên khoa",
        ),
      ),
      body: ListView.builder(
        itemCount: dsChuyenKhoa.length,
        itemBuilder: (context, index) {
          final chuyenKhoa = dsChuyenKhoa[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Icon(
                  chuyenKhoa.icon,
                  color: Colors.blue,
                ),
              ),
              title: Text(
                chuyenKhoa.tenChuyenKhoa,
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 18,
              ),
              onTap: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  SnackBar(
                    content: Text(
                      chuyenKhoa.tenChuyenKhoa,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
