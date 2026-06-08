// lib/pages/auth/register_page.dart
import 'package:flutter/material.dart';

// ==================== MODEL TÀI KHOẢN ====================
class UserAccount {
  String username;
  String password;
  String role;
  String fullName;
  String email;
  String phone;

  UserAccount({
    required this.username,
    required this.password,
    required this.role,
    this.fullName = "",
    this.email = "",
    this.phone = "",
  });
}

// ==================== DATABASE TÀI KHOẢN ====================
class AccountDatabase {
  static List<UserAccount> _accounts = [];

  static void initData() {
    _accounts = [
      // Admin
      UserAccount(
          username: "admin",
          password: "123",
          role: "admin",
          fullName: "Quản trị viên",
          email: "admin@hospital.com"),
      UserAccount(
          username: "quanly",
          password: "123",
          role: "admin",
          fullName: "Quản lý",
          email: "quanly@hospital.com"),

      // Bác sĩ
      UserAccount(
          username: "tranbahieu",
          password: "123",
          role: "bacsi",
          fullName: "Trần Bá Hiếu",
          email: "hieu@hospital.com"),
      UserAccount(
          username: "lethanhbinh",
          password: "123",
          role: "bacsi",
          fullName: "Lê Thanh Bình",
          email: "binh@hospital.com"),
      UserAccount(
          username: "vukimchi",
          password: "123",
          role: "bacsi",
          fullName: "Vũ Kim Chi",
          email: "chi@hospital.com"),
      UserAccount(
          username: "phamtranlinh",
          password: "123",
          role: "bacsi",
          fullName: "Phạm Trần Linh",
          email: "linh@hospital.com"),
      UserAccount(
          username: "nguyenthihoa",
          password: "123",
          role: "bacsi",
          fullName: "Nguyễn Thị Hoa",
          email: "hoa@hospital.com"),
      UserAccount(
          username: "nguyenmauthuc",
          password: "123",
          role: "bacsi",
          fullName: "Nguyễn Mậu Thực",
          email: "thuc@hospital.com"),
      UserAccount(
          username: "nguyenminhtrang",
          password: "123",
          role: "bacsi",
          fullName: "Nguyễn Minh Trang",
          email: "trang@hospital.com"),
      UserAccount(
          username: "phamphuongdong",
          password: "123",
          role: "bacsi",
          fullName: "Phạm Phương Đông",
          email: "dong@hospital.com"),
      UserAccount(
          username: "nguyenthanhnam",
          password: "123",
          role: "bacsi",
          fullName: "Nguyễn Thành Nam",
          email: "nam@hospital.com"),
      UserAccount(
          username: "phamcongkhac",
          password: "123",
          role: "bacsi",
          fullName: "Phạm Công Khắc",
          email: "khac@hospital.com"),
      UserAccount(
          username: "lesyhung",
          password: "123",
          role: "bacsi",
          fullName: "Lê Sỹ Hùng",
          email: "hung@hospital.com"),
      UserAccount(
          username: "lecongdinh",
          password: "123",
          role: "bacsi",
          fullName: "Lê Công Định",
          email: "dinh@hospital.com"),
      UserAccount(
          username: "vutrungluong",
          password: "123",
          role: "bacsi",
          fullName: "Vũ Trung Lương",
          email: "luong@hospital.com"),
      UserAccount(
          username: "daotrungdung",
          password: "123",
          role: "bacsi",
          fullName: "Đào Trung Dũng",
          email: "dung@hospital.com"),
      UserAccount(
          username: "dongvanthanh",
          password: "123",
          role: "bacsi",
          fullName: "Đồng Văn Thành",
          email: "thanh@hospital.com"),
      UserAccount(
          username: "daohunghanh",
          password: "123",
          role: "bacsi",
          fullName: "Đào Hùng Hạnh",
          email: "hanh@hospital.com"),

      // Bệnh nhân
      UserAccount(
          username: "nguyenvanan",
          password: "123",
          role: "benhnhan",
          fullName: "Nguyễn Văn An",
          email: "an@email.com",
          phone: "0901111111"),
      UserAccount(
          username: "tranthithanhbinh",
          password: "123",
          role: "benhnhan",
          fullName: "Trần Thị Thanh Bình",
          email: "binh@email.com",
          phone: "0902222222"),
      UserAccount(
          username: "buivancuong",
          password: "123",
          role: "benhnhan",
          fullName: "Bùi Văn Cường",
          email: "cuong@email.com",
          phone: "0903333333"),
      UserAccount(
          username: "ledon",
          password: "123",
          role: "benhnhan",
          fullName: "Lê Đơn",
          email: "don@email.com",
          phone: "0904444444"),
      UserAccount(
          username: "lethihuyen",
          password: "123",
          role: "benhnhan",
          fullName: "Lê Thị Huyền",
          email: "huyen@email.com",
          phone: "0905555555"),
      UserAccount(
          username: "hoangthicamnhung",
          password: "123",
          role: "benhnhan",
          fullName: "Hoàng Thị Cẩm Nhung",
          email: "nhung@email.com",
          phone: "0906666666"),
      UserAccount(
          username: "hovanlau",
          password: "123",
          role: "benhnhan",
          fullName: "Hồ Văn Lâu",
          email: "lau@email.com",
          phone: "0907777777"),
      UserAccount(
          username: "hoangdinhphong",
          password: "123",
          role: "benhnhan",
          fullName: "Hoàng Đình Phòng",
          email: "phong@email.com",
          phone: "0908888888"),
      UserAccount(
          username: "vovanlinh",
          password: "123",
          role: "benhnhan",
          fullName: "Võ Văn Linh",
          email: "linh@email.com",
          phone: "0356589905"),
      UserAccount(
          username: "voduy tu",
          password: "123",
          role: "benhnhan",
          fullName: "Võ Duy Tứ",
          email: "tu@email.com",
          phone: "0789686756"),
      UserAccount(
          username: "huynhdinhngoc",
          password: "123",
          role: "benhnhan",
          fullName: "Huỳnh Đình Ngọc",
          email: "ngoc@email.com",
          phone: "0867546464"),
      UserAccount(
          username: "lethingocthanh",
          password: "123",
          role: "benhnhan",
          fullName: "Lê Thị Ngọc Thanh",
          email: "thanh@email.com",
          phone: "0986765675"),
      UserAccount(
          username: "duongvanthuan",
          password: "123",
          role: "benhnhan",
          fullName: "Dương Văn Thuận",
          email: "thuan@email.com",
          phone: "0688978878"),
      UserAccount(
          username: "hoangquoctien",
          password: "123",
          role: "benhnhan",
          fullName: "Hoàng Quốc Tiến",
          email: "tien@email.com",
          phone: "0766778888"),
      UserAccount(
          username: "tranquy",
          password: "123",
          role: "benhnhan",
          fullName: "Trần Quý",
          email: "quy@email.com",
          phone: "0787568775"),
    ];
  }

  static List<UserAccount> getAllAccounts() => _accounts;
  static bool isUsernameExist(String username) =>
      _accounts.any((a) => a.username == username);
  static bool isEmailExist(String email) =>
      _accounts.any((a) => a.email == email);
  static void addAccount(UserAccount account) => _accounts.add(account);
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _errorMessage;

  // Màu sắc chủ đạo (đồng bộ với login_page)
  final Color _primaryColor = const Color(0xFF0D47A1);
  final Color _gradientStart = const Color(0xFF2196F3);
  final Color _gradientEnd = const Color(0xFF00BCD4);

  @override
  void initState() {
    super.initState();
    AccountDatabase.initData();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final username = _usernameController.text.trim();
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty ||
        fullName.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      setState(() => _errorMessage = "Vui lòng nhập đầy đủ thông tin bắt buộc");
      return;
    }

    if (password.length < 3) {
      setState(() => _errorMessage = "Mật khẩu phải có ít nhất 3 ký tự");
      return;
    }

    if (AccountDatabase.isUsernameExist(username)) {
      setState(() => _errorMessage = "Tên đăng nhập đã tồn tại");
      return;
    }

    if (AccountDatabase.isEmailExist(email)) {
      setState(() => _errorMessage = "Email đã được sử dụng");
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    final newAccount = UserAccount(
      username: username,
      password: password,
      role: "benhnhan",
      fullName: fullName,
      email: email,
      phone: phone,
    );

    AccountDatabase.addAccount(newAccount);
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Đăng ký thành công! Vui lòng đăng nhập"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  void _clearError() => setState(() => _errorMessage = null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              const Color(0xFFF5F7FA),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildRegisterCard(),
                  const SizedBox(height: 24),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [_gradientStart, _gradientEnd]),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: _gradientStart.withOpacity(0.4),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.app_registration,
            size: 44,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "MediBook",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Đăng ký để đặt lịch khám dễ dàng",
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterCard() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 450),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Tạo tài khoản mới",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D47A1),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "Điền thông tin để bắt đầu",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Tên đăng nhập
            _buildTextField(
              controller: _usernameController,
              label: "Tên đăng nhập *",
              hint: "Chọn tên đăng nhập",
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 18),

            // Họ và tên
            _buildTextField(
              controller: _fullNameController,
              label: "Họ và tên *",
              hint: "Nhập họ và tên đầy đủ",
              icon: Icons.badge_outlined,
            ),
            const SizedBox(height: 18),

            // Email
            _buildTextField(
              controller: _emailController,
              label: "Email *",
              hint: "example@email.com",
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 18),

            // Số điện thoại
            _buildTextField(
              controller: _phoneController,
              label: "Số điện thoại",
              hint: "Nhập số điện thoại (không bắt buộc)",
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 18),

            // Mật khẩu
            _buildTextField(
              controller: _passwordController,
              label: "Mật khẩu *",
              hint: "Tối thiểu 3 ký tự",
              icon: Icons.lock_outline,
              obscureText: _obscurePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),

            // Thông báo lỗi
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline,
                        color: Colors.red.shade700, size: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(
                          color: Colors.red.shade700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 24),

            // Nút đăng ký
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleRegister,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.app_registration, size: 18),
                          SizedBox(width: 10),
                          Text(
                            "Đăng ký",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 20),

            // Đã có tài khoản?
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Đã có tài khoản? ",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Đăng nhập ngay",
                    style: TextStyle(
                      color: _gradientStart,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          onChanged: (_) => _clearError(),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            prefixIcon: Icon(icon, color: _gradientStart, size: 20),
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: _gradientStart, width: 2),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Text(
          "Đặt lịch khám bệnh trực tuyến",
          style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
        ),
        const SizedBox(height: 4),
        Text(
          "© 2026 - MediBook",
          style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
        ),
      ],
    );
  }
}
