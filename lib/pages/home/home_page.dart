// lib/pages/home/home_page.dart
import 'package:flutter/material.dart';
import 'package:khambenh/pages/about_page.dart';
import 'package:khambenh/pages/auth/login_page.dart';
import 'package:khambenh/pages/booking/booking_page.dart';
import 'package:khambenh/pages/doctor/doctor_page.dart';
import 'package:khambenh/pages/history/history_page.dart';
import 'package:khambenh/pages/history/payment_history_page.dart';
import 'package:khambenh/pages/management_page.dart';
import 'package:khambenh/pages/profile_page.dart';
import 'package:khambenh/pages/specialty_page.dart';
import 'package:khambenh/widgets/chat/chat_box.dart';
import 'package:khambenh/services/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  UserAccount? _currentUser;
  int totalDoctors = 0;
  int totalSpecialties = 8;
  int totalPatients = 0;
  int totalAppointments = 0;
  int _selectedIndex = 0;
  bool _isChatOpen = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Màu sắc chủ đạo
  final Color _primaryColor = const Color(0xFF0D47A1);
  final Color _secondaryColor = const Color(0xFF00BCD4);
  final Color _gradientStart = const Color(0xFF2196F3);
  final Color _gradientEnd = const Color(0xFF00BCD4);

  // Danh sách menu
  final List<Map<String, dynamic>> _menus = [
    {
      "title": "Bác sĩ",
      "icon": Icons.person_outline,
      "color": const Color(0xFF2196F3),
      "gradient": [const Color(0xFF2196F3), const Color(0xFF1976D2)],
      "page": const DoctorPage(),
      "description": "Đội ngũ giàu kinh nghiệm",
    },
    {
      "title": "Chuyên khoa",
      "icon": Icons.medical_services,
      "color": const Color(0xFF4CAF50),
      "gradient": [const Color(0xFF4CAF50), const Color(0xFF388E3C)],
      "page": const SpecialtyPage(),
      "description": "Đa dạng chuyên khoa",
    },
    {
      "title": "Đặt lịch",
      "icon": Icons.calendar_today,
      "color": const Color(0xFFFF9800),
      "gradient": [const Color(0xFFFF9800), const Color(0xFFF57C00)],
      "page": const BookingPage(),
      "description": "Đặt lịch nhanh chóng",
    },
    {
      "title": "Lịch sử",
      "icon": Icons.history,
      "color": const Color(0xFF9C27B0),
      "gradient": [const Color(0xFF9C27B0), const Color(0xFF7B1FA2)],
      "page": const HistoryPage(),
      "description": "Xem lịch sử khám",
    },
    {
      "title": "Thanh toán",
      "icon": Icons.payment,
      "color": const Color(0xFFE91E63),
      "gradient": [const Color(0xFFE91E63), const Color(0xFFC2185B)],
      "page": const PaymentHistoryPage(),
      "description": "Quản lý giao dịch",
    },
    {
      "title": "Hồ sơ",
      "icon": Icons.person,
      "color": const Color(0xFF009688),
      "gradient": [const Color(0xFF009688), const Color(0xFF00796B)],
      "page": const ProfilePage(),
      "description": "Quản lý thông tin",
    },
    {
      "title": "Tư vấn",
      "icon": Icons.support_agent,
      "color": const Color(0xFF00BCD4),
      "gradient": [const Color(0xFF00BCD4), const Color(0xFF0097A7)],
      "page": null,
      "description": "Hỗ trợ 24/7",
    },
    {
      "title": "Quản lý",
      "icon": Icons.settings,
      "color": const Color(0xFF607D8B),
      "gradient": [const Color(0xFF607D8B), const Color(0xFF455A64)],
      "page": const ManagementPage(),
      "description": "Quản trị hệ thống",
    },
    {
      "title": "Giới thiệu",
      "icon": Icons.info_outline,
      "color": const Color(0xFF3F51B5),
      "gradient": [const Color(0xFF3F51B5), const Color(0xFF303F9F)],
      "page": const AboutPage(),
      "description": "Về chúng tôi",
    }
  ];

  // Danh sách đánh giá
  final List<Map<String, dynamic>> _testimonials = [
    {
      'name': 'Nguyễn Thị Hương',
      'avatar': 'H',
      'rating': 5,
      'comment': 'Rất hài lòng với dịch vụ. Đặt lịch nhanh, bác sĩ tận tâm.',
      'date': '15/05/2024',
    },
    {
      'name': 'Trần Văn Nam',
      'avatar': 'N',
      'rating': 4,
      'comment': 'Giao diện đẹp, dễ sử dụng. Tôi sẽ giới thiệu cho bạn bè.',
      'date': '10/05/2024',
    },
    {
      'name': 'Lê Thị Mai',
      'avatar': 'M',
      'rating': 5,
      'comment': 'Hỗ trợ khách hàng rất tốt, giải đáp thắc mắc nhanh chóng.',
      'date': '05/05/2024',
    },
    {
      'name': 'Phạm Quốc Anh',
      'avatar': 'A',
      'rating': 5,
      'comment': 'Tiết kiệm thời gian chờ đợi, rất tiện lợi.',
      'date': '28/04/2024',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
    final allUsers = AuthService.getAllUsers();
    totalDoctors = allUsers.where((user) => user.role == 'bacsi').length;
    totalPatients = allUsers.where((user) => user.role == 'benhnhan').length;
    totalAppointments = 24;

    // Lấy user hiện tại và cập nhật state
    _currentUser = AuthService.getCurrentUser();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  void _loadCurrentUser() {
    final user = AuthService.getCurrentUser();
    if (user != null) {
      if (_currentUser == null || _currentUser!.username != user.username) {
        setState(() {
          _currentUser = user;
        });
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Cập nhật user mỗi khi dependencies thay đổi
    _loadCurrentUser();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Xác nhận đăng xuất"),
        content: const Text("Bạn có chắc chắn muốn đăng xuất khỏi hệ thống?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              AuthService.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Đăng xuất"),
          ),
        ],
      ),
    );
  }

  void _openChat() {
    setState(() {
      _isChatOpen = true;
    });
  }

  void _closeChat() {
    setState(() {
      _isChatOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Luôn kiểm tra và cập nhật user mỗi khi build
    _loadCurrentUser();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          Row(
            children: [
              _buildSidebar(),
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildWelcomeBanner(),
                        const SizedBox(height: 28),
                        _buildStatsRow(),
                        const SizedBox(height: 32),
                        _buildServicesGrid(),
                        const SizedBox(height: 32),
                        _buildTestimonials(),
                        const SizedBox(height: 24),
                        _buildSupportCard(),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_isChatOpen)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: ChatBox(
                    onClose: _closeChat,
                    doctorName: "Bác sĩ Nguyễn Thành Nam",
                    doctorAvatar: "👨‍⚕️",
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ==================== SIDEBAR ====================
  Widget _buildSidebar() {
    // Lấy tên hiển thị
    String displayName = "Người dùng";
    if (_currentUser != null) {
      displayName = _currentUser!.fullName;
    } else {
      // Thử lấy lại một lần nữa
      final user = AuthService.getCurrentUser();
      if (user != null) {
        displayName = user.fullName;
      }
    }

    // Lấy chữ cái đầu
    String firstLetter =
        displayName.isNotEmpty ? displayName[0].toUpperCase() : "U";
    if (displayName == "Người dùng") {
      firstLetter = "U";
    }

    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo
          Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_gradientStart, _gradientEnd],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_hospital, color: Colors.white, size: 32),
                  SizedBox(width: 8),
                  Text(
                    "MediBook",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // User info
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [_gradientStart, _gradientEnd],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryColor.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 36,
                    backgroundColor: Colors.white,
                    child: Text(
                      firstLetter,
                      style: const TextStyle(
                        color: Color(0xFF0D47A1),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  displayName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [_gradientStart, _gradientEnd],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _currentUser?.role == "bacsi" ? "Bác sĩ" : "Bệnh nhân",
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.grey.shade200, thickness: 1),
          // Menu list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _menus.length,
              itemBuilder: (context, index) {
                final menu = _menus[index];
                final isSelected = _selectedIndex == index;
                return _buildMenuItem(
                  icon: menu["icon"],
                  title: menu["title"],
                  isSelected: isSelected,
                  onTap: () {
                    setState(() => _selectedIndex = index);
                    if (menu["title"] == "Tư vấn") {
                      _openChat();
                    } else if (menu["page"] != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => menu["page"]),
                      );
                    }
                  },
                  color: menu["color"],
                );
              },
            ),
          ),
          // Logout
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout, size: 18),
              label: const Text("Đăng xuất", style: TextStyle(fontSize: 13)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF5350),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? color : Colors.grey.shade600,
              size: 22,
            ),
            const SizedBox(width: 14),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? color : Colors.grey.shade700,
              ),
            ),
            const Spacer(),
            if (isSelected) Icon(Icons.chevron_right, color: color, size: 18),
          ],
        ),
      ),
    );
  }

  // ==================== MAIN CONTENT ====================
  Widget _buildWelcomeBanner() {
    // Lấy tên hiển thị cho banner
    String displayName = "bạn";
    if (_currentUser != null && _currentUser!.fullName.isNotEmpty) {
      displayName = _currentUser!.fullName;
    } else {
      final user = AuthService.getCurrentUser();
      if (user != null && user.fullName.isNotEmpty) {
        displayName = user.fullName;
      }
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_gradientStart, _gradientEnd],
        ),
        boxShadow: [
          BoxShadow(
            color: _gradientStart.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Chào mừng $displayName! 👋",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Hệ thống đặt lịch khám bệnh trực tuyến hàng đầu",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BookingPage()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.medical_information,
                            size: 18, color: _gradientStart),
                        const SizedBox(width: 8),
                        Text(
                          "Đặt lịch ngay",
                          style: TextStyle(
                              color: _gradientStart,
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.medical_services,
              color: Colors.white,
              size: 56,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      {
        'title': 'Bác sĩ',
        'value': totalDoctors,
        'color': const Color(0xFF2196F3),
        'icon': Icons.person,
        'trend': '+12%'
      },
      {
        'title': 'Chuyên khoa',
        'value': totalSpecialties,
        'color': const Color(0xFF4CAF50),
        'icon': Icons.medical_services,
        'trend': '+2'
      },
      {
        'title': 'Bệnh nhân',
        'value': totalPatients,
        'color': const Color(0xFF9C27B0),
        'icon': Icons.people,
        'trend': '+28%'
      },
      {
        'title': 'Lịch hẹn',
        'value': totalAppointments,
        'color': const Color(0xFFFF9800),
        'icon': Icons.calendar_today,
        'trend': '+8'
      },
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            stat['color'] as Color,
                            (stat['color'] as Color).withOpacity(0.7)
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(stat['icon'] as IconData,
                          color: Colors.white, size: 18),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: (stat['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        stat['trend'] as String,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: stat['color'] as Color,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  stat['value'].toString(),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: stat['color'] as Color,
                  ),
                ),
                Text(
                  stat['title'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildServicesGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Dịch vụ của chúng tôi",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A237E),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Chăm sóc sức khỏe toàn diện, tiện lợi và nhanh chóng",
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _menus.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final item = _menus[index];
            return _buildServiceCard(
              icon: item["icon"],
              title: item["title"],
              gradient: item["gradient"],
              description: item["description"],
              onTap: () {
                if (item["title"] == "Tư vấn") {
                  _openChat();
                } else if (item["page"] != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item["page"]),
                  );
                }
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildServiceCard({
    required IconData icon,
    required String title,
    required List<Color> gradient,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradient,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: gradient[0].withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, size: 28, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: gradient[0],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTestimonials() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Bệnh nhân nói gì về chúng tôi",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A237E),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Những trải nghiệm thực tế",
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _testimonials.length,
            itemBuilder: (context, index) {
              final review = _testimonials[index];
              return Container(
                width: 300,
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: const Color(0xFFE3F2FD),
                          child: Text(
                            review['avatar'] as String,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              review['name'] as String,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A237E),
                              ),
                            ),
                            Row(
                              children: List.generate(5, (star) {
                                return Icon(
                                  star < (review['rating'] as int)
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 14,
                                  color: Colors.amber,
                                );
                              }),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          review['date'] as String,
                          style: TextStyle(
                              fontSize: 10, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      review['comment'] as String,
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade700),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSupportCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFFE8EAF6), const Color(0xFFE3F2FD)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFC5CAE9), width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "💬 Hỗ trợ trực tuyến 24/7",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Đội ngũ tư vấn viên luôn sẵn sàng giải đáp mọi thắc mắc",
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: _openChat,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [_gradientStart, _gradientEnd],
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.chat, size: 16, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          "Chat ngay với bác sĩ",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.support_agent,
              size: 48,
              color: Color(0xFF00BCD4),
            ),
          ),
        ],
      ),
    );
  }
}
