// lib/pages/specialty/specialty_detail_page.dart

import 'package:flutter/material.dart';
import 'package:khambenh/pages/booking/booking_page.dart';

class SpecialtyDetailPage extends StatelessWidget {
  final Map<String, dynamic> specialty;

  const SpecialtyDetailPage({
    super.key,
    required this.specialty,
  });

  // ================= ICON CHUYÊN KHOA =================

  IconData _getSpecialtyIcon(String specialtyName) {
    switch (specialtyName) {
      case "Tim mạch":
        return Icons.favorite;
      case "Nhi khoa":
        return Icons.child_care;
      case "Tai - Mũi - Họng":
        return Icons.hearing;
      case "Răng - Hàm - Mặt":
        return Icons.medical_services;
      case "Y học cổ truyền":
        return Icons.spa;
      case "Nội tổng hợp":
        return Icons.local_hospital;
      case "Da liễu":
        return Icons.face;
      case "Chấn thương chỉnh hình":
        return Icons.fitness_center;
      case "Xét nghiệm":
        return Icons.science;
      case "Ung bướu":
        return Icons.science;
      default:
        return Icons.medical_services;
    }
  }

  // ================= MÀU SẮC CHUYÊN KHOA =================

  Color _getSpecialtyColor(String specialtyName) {
    switch (specialtyName) {
      case "Tim mạch":
        return const Color(0xFFE74C3C);
      case "Nhi khoa":
        return const Color(0xFF2ECC71);
      case "Tai - Mũi - Họng":
        return const Color(0xFFF39C12);
      case "Răng - Hàm - Mặt":
        return const Color(0xFF3498DB);
      case "Y học cổ truyền":
        return const Color(0xFF8E44AD);
      case "Nội tổng hợp":
        return const Color(0xFF1ABC9C);
      case "Da liễu":
        return const Color(0xFFE67E22);
      case "Chấn thương chỉnh hình":
        return const Color(0xFF2980B9);
      case "Xét nghiệm":
        return const Color(0xFF16A085);
      default:
        return const Color(0xFF3498DB);
    }
  }

  // ================= DANH SÁCH DỊCH VỤ =================

  List<Map<String, dynamic>> _getServicesBySpecialty(String specialtyName) {
    switch (specialtyName) {
      case "Chấn thương chỉnh hình":
        return [
          {
            "icon": Icons.healing,
            "title": "Phẫu thuật thay khớp háng - khớp gối"
          },
          {
            "icon": Icons.medical_services,
            "title": "Nội soi khớp vai - khớp gối"
          },
          {
            "icon": Icons.fitness_center,
            "title": "Vật lý trị liệu phục hồi chức năng"
          },
          {
            "icon": Icons.local_hospital,
            "title": "Điều trị thoát vị đĩa đệm không phẫu thuật"
          },
          {
            "icon": Icons.health_and_safety,
            "title": "Kết hợp xương bằng nẹp vít hiện đại"
          },
          {
            "icon": Icons.accessibility,
            "title": "Điều trị các bệnh lý cột sống"
          },
          {"icon": Icons.sports_mma, "title": "Điều trị chấn thương thể thao"},
        ];
      case "Xét nghiệm":
        return [
          {"icon": Icons.science, "title": "Xét nghiệm máu tổng quát"},
          {
            "icon": Icons.biotech,
            "title": "Xét nghiệm sinh hóa (đường, mỡ, gan, thận)"
          },
          {
            "icon": Icons.medical_information,
            "title": "Xét nghiệm vi sinh (vi khuẩn, virus)"
          },
          {"icon": Icons.water_drop, "title": "Xét nghiệm nước tiểu, phân"},
          {
            "icon": Icons.heart_broken,
            "title": "Xét nghiệm nội tiết - miễn dịch"
          },
          {
            "icon": Icons.graphic_eq,
            "title": "Xét nghiệm Hormone - Chức năng tuyến giáp"
          },
          {
            "icon": Icons.pregnant_woman,
            "title": "Xét nghiệm sàng lọc trước sinh"
          },
          {"icon": Icons.coronavirus, "title": "Xét nghiệm Covid - Cúm A,B"},
        ];
      default:
        return [
          {"icon": Icons.favorite, "title": "Khám và tư vấn chuyên sâu"},
          {
            "icon": Icons.medical_services,
            "title": "Điều trị bằng công nghệ hiện đại"
          },
          {
            "icon": Icons.health_and_safety,
            "title": "Theo dõi sức khỏe định kỳ"
          },
          {
            "icon": Icons.local_hospital,
            "title": "Đội ngũ bác sĩ giàu kinh nghiệm"
          },
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final services = _getServicesBySpecialty(specialty["name"]);
    final specialtyIcon = _getSpecialtyIcon(specialty["name"]);
    final specialtyColor = _getSpecialtyColor(specialty["name"]);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: specialtyColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          specialty["name"],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= HEADER GRADIENT =================
            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    specialtyColor,
                    specialtyColor.withOpacity(0.7),
                  ],
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 130,
                      width: 130,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          specialtyIcon,
                          size: 65,
                          color: specialtyColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      specialty["name"],
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        specialty["description"],
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= CONTENT =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= GIỚI THIỆU =================
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        decoration: BoxDecoration(
                          color: specialtyColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Giới thiệu",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    specialty["detail"],
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // ================= DỊCH VỤ NỔI BẬT =================
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        decoration: BoxDecoration(
                          color: specialtyColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Dịch vụ nổi bật",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ...services.map((service) => _buildServiceItem(
                        service["icon"],
                        service["title"],
                        specialtyColor,
                      )),

                  const SizedBox(height: 32),

                  // ================= LƯU Ý / HƯỚNG DẪN =================
                  if (specialty["name"] == "Chấn thương chỉnh hình")
                    _buildExtraInfo(
                      "💪 Lưu ý quan trọng",
                      "• Điều trị sớm giúp phục hồi nhanh hơn\n"
                          "• Tuân thủ phác đồ điều trị của bác sĩ\n"
                          "• Kết hợp vật lý trị liệu sau phẫu thuật\n"
                          "• Tái khám đúng hẹn để theo dõi tiến triển\n"
                          "• Tránh vận động mạnh trong thời gian điều trị",
                      const Color(0xFFF39C12),
                    ),

                  if (specialty["name"] == "Xét nghiệm")
                    _buildExtraInfo(
                      "🔬 Hướng dẫn trước khi xét nghiệm",
                      "• Nhịn ăn 8-12 giờ trước khi lấy máu\n"
                          "• Uống đủ nước trước khi lấy mẫu\n"
                          "• Thông báo thuốc đang sử dụng cho bác sĩ\n"
                          "• Kết quả xét nghiệm có sau 2-4 giờ\n"
                          "• Mang theo phiếu yêu cầu xét nghiệm (nếu có)",
                      const Color(0xFF16A085),
                    ),

                  const SizedBox(height: 32),

                  // ================= THÔNG TIN LIÊN HỆ =================
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        decoration: BoxDecoration(
                          color: specialtyColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Thông tin liên hệ",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  _buildContactItem(
                    Icons.location_on_outlined,
                    "Tầng 2, Khu nhà A, Phòng khám Đa khoa",
                    specialtyColor,
                  ),
                  _buildContactItem(
                    Icons.access_time,
                    "Thứ 2 - Thứ 7: 07:30 - 17:00 | Chủ nhật: 08:00 - 12:00",
                    specialtyColor,
                  ),
                  _buildContactItem(
                    Icons.phone_in_talk_outlined,
                    "Hotline hỗ trợ: 1900 6868",
                    specialtyColor,
                  ),
                  _buildContactItem(
                    Icons.email_outlined,
                    "Email: datlichtructuyen@gmail.com",
                    specialtyColor,
                  ),
                  _buildContactItem(
                    Icons.language,
                    "Website: www.datlichtructuyen.vn",
                    specialtyColor,
                  ),

                  const SizedBox(height: 32),

                  // ================= NÚT ĐẶT LỊCH =================
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: specialtyColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 3,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BookingPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Đặt Lịch Khám Ngay",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SERVICE ITEM =================
  Widget _buildServiceItem(IconData icon, String title, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2C3E50),
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios,
              size: 14, color: color.withOpacity(0.5)),
        ],
      ),
    );
  }

  // ================= EXTRA INFO =================
  Widget _buildExtraInfo(String title, String content, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: color.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  // ================= CONTACT ITEM =================
  Widget _buildContactItem(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF546E7A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
