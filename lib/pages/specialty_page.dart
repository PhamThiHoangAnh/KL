import 'package:flutter/material.dart';
import 'package:khambenh/pages/booking/booking_page.dart';

class SpecialtyPage extends StatelessWidget {
  const SpecialtyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final specialties = [
      {
        "name": "Tim Mạch",
        "image": "assets/images/timmach.png",
        "description": "Khám & điều trị tim mạch",
        "detail":
            "Khoa Tim Mạch chuyên khám, chẩn đoán và điều trị các bệnh lý tim mạch như cao huyết áp, suy tim, rối loạn nhịp tim, thiếu máu cơ tim và bệnh mạch vành. Khoa được trang bị hệ thống máy điện tim, siêu âm tim và các thiết bị theo dõi hiện đại nhằm hỗ trợ bác sĩ trong việc chẩn đoán và điều trị chính xác. Đội ngũ y bác sĩ giàu kinh nghiệm luôn tận tâm tư vấn, theo dõi và chăm sóc sức khỏe tim mạch cho bệnh nhân, giúp nâng cao chất lượng cuộc sống và phòng ngừa các biến chứng nguy hiểm.",
        "icon": Icons.favorite,
        "color": Colors.red,
      },
      {
        "name": "Tai Mũi Họng",
        "image": "assets/images/taimuihong.png",
        "description": "Nội soi tai mũi họng",
        "detail":
            "Khoa Tai Mũi Họng chuyên khám, chẩn đoán và điều trị các bệnh lý liên quan đến tai, mũi và họng như viêm xoang, viêm họng, viêm amidan, ù tai, suy giảm thính lực và dị ứng đường hô hấp. Khoa sử dụng hệ thống nội soi hiện đại giúp phát hiện bệnh chính xác và nhanh chóng. Đội ngũ bác sĩ luôn tận tình tư vấn, đưa ra phác đồ điều trị phù hợp nhằm mang lại hiệu quả cao và đảm bảo an toàn cho bệnh nhân trong suốt quá trình điều trị.",
        "icon": Icons.hearing,
        "color": Colors.orange,
      },
      {
        "name": "Nhi Khoa",
        "image": "assets/images/nhi.png",
        "description": "Sức khỏe toàn diện cho bé",
        "detail":
            "Khoa Nhi chuyên chăm sóc sức khỏe cho trẻ em từ sơ sinh đến thiếu niên với môi trường khám chữa bệnh thân thiện và an toàn. Khoa cung cấp các dịch vụ khám bệnh tổng quát, tiêm chủng, tư vấn dinh dưỡng và điều trị các bệnh lý thường gặp ở trẻ nhỏ. Đội ngũ bác sĩ nhi khoa nhiều kinh nghiệm luôn quan tâm và chăm sóc tận tình, giúp trẻ cảm thấy thoải mái trong quá trình thăm khám và điều trị.",
        "icon": Icons.child_care,
        "color": Colors.green,
      },
      {
        "name": "Ung Bướu",
        "image": "assets/images/ungbuou.png",
        "description": "Tầm soát & tư vấn ung thư",
        "detail":
            "Khoa Ung Bướu chuyên tầm soát, chẩn đoán và điều trị các bệnh ung thư bằng những phương pháp hiện đại và hiệu quả. Khoa luôn chú trọng xây dựng phác đồ điều trị phù hợp cho từng bệnh nhân, kết hợp hỗ trợ tâm lý trong suốt quá trình điều trị. Với đội ngũ bác sĩ chuyên môn cao cùng hệ thống thiết bị tiên tiến, khoa mang đến dịch vụ chăm sóc toàn diện, góp phần nâng cao hiệu quả điều trị và chất lượng cuộc sống cho người bệnh.",
        "icon": Icons.health_and_safety,
        "color": Colors.purple,
      },
      {
        "name": "Nội Tổng Quát",
        "image": "assets/images/noi.png",
        "description": "Kiểm tra sức khỏe tổng quát",
        "detail":
            "Khoa Nội Tổng Quát chuyên khám và điều trị các bệnh lý nội khoa như tiểu đường, huyết áp, bệnh tiêu hóa, hô hấp và các bệnh mãn tính khác. Khoa thường xuyên thực hiện các chương trình kiểm tra sức khỏe định kỳ nhằm phát hiện sớm các dấu hiệu bệnh lý và đưa ra phương án điều trị phù hợp. Đội ngũ bác sĩ tận tâm cùng quy trình khám chữa bệnh chuyên nghiệp giúp bệnh nhân yên tâm trong quá trình điều trị.",
        "icon": Icons.local_hospital,
        "color": Colors.teal,
      },
      {
        "name": "Y Học Cổ Truyền",
        "image": "assets/images/yhoc.png",
        "description": "Châm cứu & trị liệu đông y",
        "detail":
            "Khoa Y Học Cổ Truyền áp dụng các phương pháp điều trị đông y như châm cứu, bấm huyệt, giác hơi và sử dụng thảo dược nhằm hỗ trợ phục hồi sức khỏe và điều trị bệnh hiệu quả. Khoa kết hợp giữa y học cổ truyền và y học hiện đại để nâng cao hiệu quả điều trị, giúp cải thiện sức khỏe toàn diện cho bệnh nhân. Đội ngũ lương y và bác sĩ luôn tận tâm theo dõi, tư vấn và đưa ra phương pháp điều trị phù hợp với từng tình trạng sức khỏe.",
        "icon": Icons.spa,
        "color": Colors.brown,
      },
      {
        "name": "Chấn thương chỉnh hình",
        "image": "assets/images/hinhanh.png",
        "description": "Điều trị các bệnh lý về xương khớp",
        "detail":
            "Khoa Chấn thương chỉnh hình chuyên điều trị các bệnh lý về xương khớp như gãy xương, trật khớp, thoát vị đĩa đệm, thoái hóa khớp, viêm khớp dạng thấp và các chấn thương thể thao. Khoa được trang bị hệ thống phẫu thuật nội soi, máy X-quang kỹ thuật số và các thiết bị vật lý trị liệu hiện đại. Đội ngũ bác sĩ giàu kinh nghiệm trong lĩnh vực phẫu thuật chỉnh hình và phục hồi chức năng, giúp bệnh nhân nhanh chóng hồi phục và trở lại cuộc sống bình thường.",
        "icon": Icons.fitness_center,
        "color": Colors.indigo,
      },
      {
        "name": "Xét nghiệm",
        "image": "assets/images/xetnghiem.png",
        "description": "Chẩn đoán chính xác bằng xét nghiệm",
        "detail":
            "Trung tâm Xét nghiệm với hệ thống máy móc hiện đại, tự động hóa cao, đảm bảo kết quả nhanh chóng và chính xác. Các loại xét nghiệm bao gồm: xét nghiệm máu (công thức máu, sinh hóa, miễn dịch), xét nghiệm nước tiểu, xét nghiệm vi sinh, xét nghiệm nội tiết, xét nghiệm di truyền và sàng lọc trước sinh. Đội ngũ kỹ thuật viên giàu kinh nghiệm, tư vấn kết quả tận tình. Kết quả xét nghiệm được trả trong ngày, phục vụ cho chẩn đoán và điều trị hiệu quả các bệnh lý.",
        "icon": Icons.science,
        "color": Colors.cyan,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF9FBFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Chuyên Khoa",
          style: TextStyle(
            color: Color(0xff1A237E),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Colors.grey.withOpacity(0.1),
            height: 1,
          ),
        ),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 32,
            ),
            itemCount: specialties.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 280,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final item = specialties[index];
              return _buildSpecialtyCard(context, item);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSpecialtyCard(
    BuildContext context,
    Map<String, dynamic> item,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 300),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SpecialtyDetailPage(specialty: item),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: item["color"].withOpacity(0.2),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: item["color"].withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 110,
                width: 110,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: item["color"].withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child:
                    item["image"] != null && item["image"].toString().isNotEmpty
                        ? Image.asset(
                            item["image"],
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                item["icon"],
                                size: 50,
                                color: item["color"],
                              );
                            },
                          )
                        : Icon(
                            item["icon"],
                            size: 50,
                            color: item["color"],
                          ),
              ),
              const SizedBox(height: 18),
              Text(
                item["name"],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  color: Color(0xff1A237E),
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  item["description"],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: item["color"],
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Xem chi tiết",
                    style: TextStyle(
                      color: item["color"],
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward,
                    size: 12,
                    color: item["color"],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SpecialtyDetailPage extends StatelessWidget {
  final Map<String, dynamic> specialty;

  const SpecialtyDetailPage({
    super.key,
    required this.specialty,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> services =
        _getServicesBySpecialty(specialty["name"]);
    final List<Map<String, dynamic>> faqs =
        _getFaqsBySpecialty(specialty["name"]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: specialty["color"],
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Chia sẻ chuyên khoa")),
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      specialty["color"],
                      specialty["color"].withOpacity(0.7),
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 130,
                        width: 130,
                        padding: const EdgeInsets.all(22),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: specialty["image"] != null &&
                                specialty["image"].toString().isNotEmpty
                            ? Image.asset(
                                specialty["image"],
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    specialty["icon"],
                                    size: 50,
                                    color: specialty["color"],
                                  );
                                },
                              )
                            : Icon(
                                specialty["icon"],
                                size: 50,
                                color: specialty["color"],
                              ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        specialty["name"],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mô tả
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: specialty["color"].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: specialty["color"].withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: specialty["color"],
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            specialty["description"],
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: specialty["color"],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Giới thiệu
                  const Text(
                    "Giới thiệu chuyên khoa",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1A237E),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    specialty["detail"],
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.8,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Dịch vụ nổi bật
                  if (services.isNotEmpty) ...[
                    const Text(
                      "Dịch vụ nổi bật",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1A237E),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...services.map((service) => _buildServiceItem(
                          service["icon"],
                          service["title"],
                          specialty["color"],
                        )),
                    const SizedBox(height: 30),
                  ],

                  // FAQ
                  if (faqs.isNotEmpty) ...[
                    const Text(
                      "Câu hỏi thường gặp",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1A237E),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...faqs.map((faq) => _buildFaqItem(
                          faq["question"],
                          faq["answer"],
                          specialty["color"],
                        )),
                    const SizedBox(height: 30),
                  ],

                  // Thông tin liên hệ
                  const Text(
                    "Thông tin liên hệ",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1A237E),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    Icons.location_on_outlined,
                    "Tầng 2, Khu nhà A, Phòng khám đa khoa ",
                    specialty["color"],
                  ),
                  _buildInfoRow(
                    Icons.access_time,
                    "Thứ 2 - Thứ 7: 07:30 - 17:00 | Chủ nhật: 08:00 - 12:00",
                    specialty["color"],
                  ),
                  _buildInfoRow(
                    Icons.phone_in_talk_outlined,
                    "Hotline hỗ trợ: 1900 1234",
                    specialty["color"],
                  ),
                  _buildInfoRow(
                    Icons.email_outlined,
                    "Email: info@phongkham@gmailcom",
                    specialty["color"],
                  ),
                  const SizedBox(height: 30),

                  // Nút đặt lịch
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: specialty["color"],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 2,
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
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(IconData icon, String title, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 14, color: color),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.question_answer, size: 18, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  question,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1A237E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Text(
              answer,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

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
          {"icon": Icons.local_hospital, "title": "Điều trị thoát vị đĩa đệm"},
          {
            "icon": Icons.health_and_safety,
            "title": "Kết hợp xương bằng nẹp vít"
          },
        ];
      case "Xét nghiệm":
        return [
          {"icon": Icons.science, "title": "Xét nghiệm máu tổng quát"},
          {"icon": Icons.biotech, "title": "Xét nghiệm sinh hóa"},
          {"icon": Icons.medical_information, "title": "Xét nghiệm vi sinh"},
          {"icon": Icons.water_drop, "title": "Xét nghiệm nước tiểu, phân"},
          {
            "icon": Icons.heart_broken,
            "title": "Xét nghiệm nội tiết - miễn dịch"
          },
        ];
      default:
        return [];
    }
  }

  List<Map<String, dynamic>> _getFaqsBySpecialty(String specialtyName) {
    switch (specialtyName) {
      case "Chấn thương chỉnh hình":
        return [
          {
            "question": "Thời gian điều trị kéo dài bao lâu?",
            "answer":
                "Thời gian điều trị phụ thuộc vào mức độ chấn thương, thường từ 2-6 tuần. Sau phẫu thuật cần thời gian phục hồi từ 3-6 tháng."
          },
          {
            "question": "Có cần phẫu thuật không?",
            "answer":
                "Không phải trường hợp nào cũng cần phẫu thuật. Bác sĩ sẽ đánh giá và tư vấn phương pháp điều trị phù hợp nhất."
          },
        ];
      case "Xét nghiệm":
        return [
          {
            "question": "Kết quả xét nghiệm có sau bao lâu?",
            "answer":
                "Kết quả xét nghiệm thường có sau 2-4 giờ đối với xét nghiệm thông thường, và 24-48 giờ đối với xét nghiệm đặc biệt."
          },
          {
            "question": "Có cần nhịn ăn trước khi xét nghiệm không?",
            "answer":
                "Đối với xét nghiệm đường huyết, mỡ máu, chức năng gan thận cần nhịn ăn 8-12 giờ. Bạn nên tham khảo hướng dẫn của bác sĩ trước khi xét nghiệm."
          },
        ];
      default:
        return [];
    }
  }
}
