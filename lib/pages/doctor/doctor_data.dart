// lib/data/doctor_data.dart
import 'doctor_model.dart';

class DoctorData {
  static final List<Doctor> _doctors = [
    Doctor(
      id: 1,
      degree: "Tiến Sĩ",
      name: "Trần Bá Hiếu",
      specialty: "Tim Mạch",
      experience: "10 năm",
      description:
          "📌 Chuyên gia Tim Mạch hàng đầu với hơn 10 năm kinh nghiệm.\n\n"
          "🎓 Tốt nghiệp xuất sắc Đại học Y Dược TP.HCM.\n\n"
          "🏥 Đã thực hiện thành công hơn 500 ca phẫu thuật tim mạch phức tạp.\n\n"
          "📝 Chuyên điều trị: Cao huyết áp, suy tim, rối loạn nhịp tim, bệnh động mạch vành.\n\n"
          "⭐ Được bệnh nhân đánh giá cao về sự tận tâm và chuyên môn.",
      price: 70000,
      imageUrl: "assets/images/doctor1.png",
      rating: 4.9,
    ),
    Doctor(
      id: 2,
      degree: "Tiến Sĩ",
      name: "Lê Thanh Bình",
      specialty: "Tim Mạch",
      experience: "10 năm",
      description:
          "📌 Chuyên gia Tim Mạch với phương pháp điều trị tiên tiến.\n\n"
          "🎓 Tiến sĩ Y khoa tại Đại học Y Hà Nội.\n\n"
          "🏥 Từng công tác tại Bệnh viện Tim mạch Trung ương.\n\n"
          "📝 Chuyên sâu về can thiệp tim mạch và điều trị tăng huyết áp.\n\n"
          "⭐ Nhiều năm liền là bác sĩ được yêu thích nhất tại phòng khám.",
      price: 70000,
      imageUrl: "assets/images/doctor2.png",
      rating: 4.8,
    ),
    Doctor(
      id: 3,
      degree: "Tiến Sĩ",
      name: "Vũ Kim Chi",
      specialty: "Tim Mạch",
      experience: "7 năm",
      description: "📌 Bác sĩ Tim Mạch tận tâm, luôn lắng nghe bệnh nhân.\n\n"
          "🎓 Bác sĩ chuyên khoa I Tim mạch.\n\n"
          "🏥 Giảng viên Đại học Y Dược TP.HCM.\n\n"
          "📝 Chuyên khám và điều trị các bệnh lý tim mạch ở người cao tuổi.\n\n"
          "⭐ Phong cách khám nhẹ nhàng, chu đáo, được nhiều bệnh nhân quý mến.",
      price: 50000,
      imageUrl: "assets/images/doctor3.png",
      rating: 4.7,
    ),
    Doctor(
      id: 4,
      degree: "Tiến Sĩ",
      name: "Phạm Trần Linh",
      specialty: "Tim Mạch",
      experience: "7 năm",
      description:
          "📌 Bác sĩ Tim Mạch giàu kinh nghiệm, phương pháp điều trị hiệu quả.\n\n"
          "🎓 Tốt nghiệp loại giỏi Đại học Y khoa Phạm Ngọc Thạch.\n\n"
          "🏥 Bác sĩ điều trị tại Khoa Tim mạch Bệnh viện Nhân dân Gia Định.\n\n"
          "📝 Chuyên điều trị suy tim, rối loạn lipid máu, bệnh mạch vành.\n\n"
          "⭐ Luôn cập nhật phác đồ điều trị mới nhất.",
      price: 50000,
      imageUrl: "assets/images/doctor4.png",
      rating: 4.6,
    ),
    Doctor(
      id: 5,
      degree: "BSCKII",
      name: "Nguyễn Thị Hoa",
      specialty: "Tim Mạch",
      experience: "5 năm",
      description:
          "📌 Bác sĩ Tim Mạch trẻ tuổi, nhiệt huyết và chuyên môn cao.\n\n"
          "🎓 Bác sĩ chuyên khoa II Tim mạch.\n\n"
          "🏥 Có nhiều bài báo khoa học được đăng trên tạp chí y khoa uy tín.\n\n"
          "📝 Chuyên chẩn đoán và điều trị tăng huyết áp, đánh trống ngực.\n\n"
          "⭐ Thân thiện, dễ gần, giải thích kỹ càng cho bệnh nhân.",
      price: 50000,
      imageUrl: "assets/images/doctor5.png",
      rating: 4.5,
    ),
    Doctor(
      id: 6,
      degree: "Thạc Sĩ",
      name: "Nguyễn Mậu Thực",
      specialty: "Y Học Cổ Truyền",
      experience: "5 năm",
      description:
          "📌 Bác sĩ Y Học Cổ Truyền, kết hợp Đông Tây y trong điều trị.\n\n"
          "🎓 Thạc sĩ Y học cổ truyền - Đại học Y Hà Nội.\n\n"
          "🏥 Chuyên điều trị bằng phương pháp châm cứu, bấm huyệt.\n\n"
          "📝 Điều trị hiệu quả các bệnh: đau vai gáy, thoái hóa cột sống, đau khớp.\n\n"
          "⭐ Phương pháp trị liệu an toàn, không dùng thuốc tây.",
      price: 50000,
      imageUrl: "assets/images/doctor6.png",
      rating: 4.5,
    ),
    Doctor(
      id: 7,
      degree: "BSCKII",
      name: "Nguyễn Minh Trang",
      specialty: "Y Học Cổ Truyền",
      experience: "3 năm",
      description:
          "📌 Bác Sĩ Y Học Cổ Truyền chuyên điều trị bằng phương pháp cổ truyền.\n\n"
          "🎓 Bác sĩ chuyên khoa II Y học cổ truyền.\n\n"
          "🏥 Có kinh nghiệm điều trị tại Viện Y học cổ truyền Quân đội.\n\n"
          "📝 Chuyên điều trị đau dây thần kinh tọa, thoát vị đĩa đệm, viêm khớp.\n\n"
          "⭐ Kết hợp xoa bóp bấm huyệt với thuốc nam gia truyền.",
      price: 50000,
      imageUrl: "assets/images/doctor7.png",
      rating: 4.4,
    ),
    Doctor(
      id: 8,
      degree: "BSCKI",
      name: "Phạm Phương Đông",
      specialty: "Y Học Cổ Truyền",
      experience: "3 năm",
      description: "📌 Bác Sĩ Y Học Cổ Truyền, tận tâm với nghề.\n\n"
          "🎓 Bác sĩ chuyên khoa I Y học cổ truyền.\n\n"
          "🏥 Đã điều trị thành công cho hàng ngàn bệnh nhân.\n\n"
          "📝 Chuyên phục hồi chức năng sau tai biến, điều trị di chứng.\n\n"
          "⭐ Luôn đặt lợi ích của bệnh nhân lên hàng đầu.",
      price: 50000,
      imageUrl: "assets/images/doctor8.png",
      rating: 4.3,
    ),
    Doctor(
      id: 9,
      degree: "Tiến Sĩ",
      name: "Nguyễn Thành Nam",
      specialty: "Nhi Khoa",
      experience: "10 năm",
      description:
          "📌 Chuyên gia Nhi Khoa hàng đầu, khám và điều trị bệnh cho trẻ em.\n\n"
          "🎓 Tiến sĩ Nhi khoa - Đại học Y Dược TP.HCM.\n\n"
          "🏥 Nguyên Trưởng khoa Nhi Bệnh viện Nhi Đồng 1.\n\n"
          "📝 Chuyên điều trị: viêm phổi, tiêu chảy, sốt xuất huyết, tay chân miệng.\n\n"
          "⭐ Rất yêu thương và kiên nhẫn với trẻ nhỏ.",
      price: 50000,
      imageUrl: "assets/images/doctor9.png",
      rating: 5.0,
    ),
    Doctor(
      id: 10,
      degree: "BSCKII",
      name: "Phạm Công Khắc",
      specialty: "Nhi Khoa",
      experience: "10 năm",
      description:
          "📌 Chuyên gia Nhi Khoa giàu kinh nghiệm, được nhiều phụ huynh tin tưởng.\n\n"
          "🎓 Bác sĩ chuyên khoa II Nhi khoa.\n\n"
          "🏥 Công tác tại Bệnh viện Nhi đồng Thành phố.\n\n"
          "📝 Chuyên khám và tư vấn dinh dưỡng cho trẻ, điều trị suy dinh dưỡng.\n\n"
          "⭐ Tận tình hướng dẫn cha mẹ cách chăm sóc trẻ tại nhà.",
      price: 50000,
      imageUrl: "assets/images/doctor10.png",
      rating: 4.9,
    ),
    Doctor(
      id: 11,
      degree: "BSCKII",
      name: "Lê Sỹ Hùng",
      specialty: "Nhi Khoa",
      experience: "7 năm",
      description: "📌 Bác sĩ Nhi Khoa chu đáo, tỉ mỉ trong từng ca khám.\n\n"
          "🎓 Bác sĩ chuyên khoa II Nhi khoa.\n\n"
          "🏥 Chuyên điều trị các bệnh về hô hấp ở trẻ em.\n\n"
          "📝 Điều trị hiệu quả: hen suyễn, viêm tiểu phế quản, viêm phổi.\n\n"
          "⭐ Luôn cập nhật phác đồ điều trị mới cho trẻ.",
      price: 50000,
      imageUrl: "assets/images/doctor11.png",
      rating: 4.7,
    ),
    Doctor(
      id: 12,
      degree: "Tiến Sĩ",
      name: "Lê Công Định",
      specialty: "Tai Mũi Họng",
      experience: "10 năm",
      description:
          "📌 Chuyên gia Tai Mũi Họng, điều trị các bệnh lý về tai, mũi, họng.\n\n"
          "🎓 Tiến sĩ Y khoa chuyên ngành Tai Mũi Họng.\n\n"
          "🏥 Có nhiều sáng kiến cải tiến trong điều trị được Bộ Y tế khen thưởng.\n\n"
          "📝 Chuyên: nội soi tai mũi họng, phẫu thuật VA, cắt amidan.\n\n"
          "⭐ Kỹ thuật nội soi chính xác, ít đau, nhanh hồi phục.",
      price: 50000,
      imageUrl: "assets/images/doctor12.png",
      rating: 4.9,
    ),
    Doctor(
      id: 13,
      degree: "Tiến Sĩ",
      name: "Vũ Trung Lương",
      specialty: "Chấn thương chỉnh hình",
      experience: "7 năm",
      description: "📌 Bác sĩ Chấn thương chỉnh hình nhiệt tình, chu đáo.\n\n"
          "🎓 Tiến sĩ Y khoa - Đại học Y Dược TP.HCM.\n\n"
          "🏥 Chuyên khám và điều trị các bệnh lý về xương khớp, chấn thương.\n\n"
          "📝 Điều trị bằng phương pháp không xâm lấn, hiệu quả cao.\n\n"
          "⭐ Tư vấn chi tiết, giải thích cặn kẽ về bệnh lý cho bệnh nhân.",
      price: 50000,
      imageUrl: "assets/images/doctor13.png",
      rating: 4.6,
    ),
    Doctor(
      id: 14,
      degree: "Tiến Sĩ",
      name: "Đào Trung Dũng",
      specialty: "Khoa Xét nghiệm",
      experience: "7 năm",
      description:
          "📌 Bác sĩ Khoa Xét nghiệm chuyên môn cao, sử dụng các kỹ thuật hiện đại.\n\n"
          "🎓 Tiến sĩ Y khoa chuyên ngành Khoa Xét nghiệm.\n\n"
          "🏥 Được đào tạo tại Pháp về kỹ thuật xét nghiệm.\n\n"
          "📝 Chuyên điều trị viêm xoang mạn tính, polyp mũi, lệch vách ngăn.\n\n"
          "⭐ Trang thiết bị hiện đại, chẩn đoán chính xác.",
      price: 50000,
      imageUrl: "assets/images/doctor14.png",
      rating: 4.6,
    ),
    Doctor(
      id: 15,
      degree: "Tiến Sĩ",
      name: "Đồng Văn Thành",
      specialty: "Nội Tổng Hợp",
      experience: "7 năm",
      description:
          "📌 Bác sĩ Nội Tổng Hợp khám và điều trị đa dạng bệnh lý nội khoa.\n\n"
          "🎓 Tiến sĩ Y khoa - Đại học Y Hà Nội.\n\n"
          "🏥 Có khả năng chẩn đoán chính xác các bệnh lý nội khoa phức tạp.\n\n"
          "📝 Chuyên điều trị: đái tháo đường, viêm loét dạ dày, gan nhiễm mỡ.\n\n"
          "⭐ Phong cách khám chuyên nghiệp, khoa học.",
      price: 50000,
      imageUrl: "assets/images/doctor15.png",
      rating: 4.5,
    ),
    Doctor(
      id: 16,
      degree: "PGS.Tiến Sĩ",
      name: "Đào Hùng Hạnh",
      specialty: "Nội Tổng Hợp",
      experience: "10 năm",
      description:
          "📌 Phó Giáo sư, Tiến sĩ chuyên ngành Nội Tổng Hợp, uy tín hàng đầu.\n\n"
          "🎓 Phó Giáo sư - Tiến sĩ Y khoa.\n\n"
          "🏥 Có nhiều công trình nghiên cứu khoa học được công bố quốc tế.\n\n"
          "📝 Chuyên khám và điều trị các bệnh lý nội khoa phức tạp, hiếm gặp.\n\n"
          "⭐ Là chuyên gia hàng đầu trong lĩnh vực Nội Tổng Hợp.",
      price: 50000,
      imageUrl: "assets/images/doctor16.png",
      rating: 4.9,
    ),
  ];

  static List<Doctor> getAllDoctors() => _doctors;

  static List<String> getAllSpecialties() {
    return _doctors.map((d) => d.specialty).toSet().toList();
  }

  static Doctor? getDoctorById(int id) {
    try {
      return _doctors.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }
}
