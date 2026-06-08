import 'package:flutter/material.dart';

class BacSiModel {
  final String id;
  final String hocVi;
  final String chuyenKhoa;
  final String kinhNghiem;
  final String moTa;
  final int giaKham;
  final String hinhAnh;

  BacSiModel({
    required this.id,
    required this.hocVi,
    required this.chuyenKhoa,
    required this.kinhNghiem,
    required this.moTa,
    required this.giaKham,
    required this.hinhAnh,
  });
}

class MenuDoctor extends StatelessWidget {
  const MenuDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu bác sĩ
    List<BacSiModel> dsBacSi = [
      BacSiModel(
        id: "1",
        hocVi: "Tiến Sĩ",
        chuyenKhoa: "Tim Mạch",
        kinhNghiem: "10 năm",
        moTa: "Chuyên gia Tim Mạch",
        giaKham: 70000,
        hinhAnh: "assets/images/doctor1.png",
      ),
      BacSiModel(
        id: "2",
        hocVi: "Tiến Sĩ",
        chuyenKhoa: "Tim Mạch",
        kinhNghiem: "10 năm",
        moTa: "Chuyên gia Tim Mạch",
        giaKham: 70000,
        hinhAnh: "assets/images/doctor2.png",
      ),
      BacSiModel(
        id: "3",
        hocVi: "Tiến Sĩ",
        chuyenKhoa: "Tim Mạch",
        kinhNghiem: "7 năm",
        moTa: "Bác sĩ Tim Mạch",
        giaKham: 50000,
        hinhAnh: "assets/images/doctor3.png",
      ),
      BacSiModel(
        id: "4",
        hocVi: "Tiến Sĩ",
        chuyenKhoa: "Tim Mạch",
        kinhNghiem: "7 năm",
        moTa: "Bác sĩ Tim Mạch",
        giaKham: 50000,
        hinhAnh: "assets/images/doctor4.png",
      ),
      BacSiModel(
        id: "5",
        hocVi: "BSCKII",
        chuyenKhoa: "Tim Mạch",
        kinhNghiem: "5 năm",
        moTa: "Bác sĩ Tim Mạch",
        giaKham: 50000,
        hinhAnh: "assets/images/doctor5.png",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Danh sách bác sĩ",
        ),
      ),
      body: ListView.builder(
        itemCount: dsBacSi.length,
        itemBuilder: (context, index) {
          final bacSi = dsBacSi[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      bacSi.hinhAnh,
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bacSi.hocVi,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Chuyên khoa: "
                          "${bacSi.chuyenKhoa}",
                        ),
                        Text(
                          "Kinh nghiệm: "
                          "${bacSi.kinhNghiem}",
                        ),
                        Text(
                          bacSi.moTa,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Giá khám: "
                          "${bacSi.giaKham} VNĐ",
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
