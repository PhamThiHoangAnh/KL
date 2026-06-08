// lib/pages/booking/booking_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:khambenh/models/appointment_service.dart';
import 'package:khambenh/models/patient.dart';
import 'package:khambenh/pages/booking/booking_success_page.dart';
import 'package:khambenh/pages/doctor/doctor_data.dart';
import 'package:khambenh/pages/doctor/doctor_model.dart';
import 'package:khambenh/services/auth_service.dart';
import 'package:khambenh/models/appointment_model.dart';
import 'package:khambenh/pages/auth/login_page.dart';

class BookingPage extends StatefulWidget {
  final Patient? selectedPatient;

  const BookingPage({super.key, this.selectedPatient});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();

  Doctor? selectedDoctor;
  DateTime? selectedDate;
  String? selectedTimeSlot;
  String? selectedReason;
  bool _isLoading = false;
  bool _isCheckingAvailability = false;
  bool _isLoggedIn = true;

  final List<String> reasons = [
    "Khám tổng quát",
    "Tái khám",
    "Tư vấn sức khỏe",
    "Khám theo chuyên khoa",
    "Khám định kỳ",
    "Tiêm chủng",
    "Cấp cứu"
  ];

  final List<String> timeSlots = [
    "08:00 - 08:30",
    "08:30 - 09:00",
    "09:00 - 09:30",
    "09:30 - 10:00",
    "10:00 - 10:30",
    "10:30 - 11:00",
    "11:00 - 11:30",
    "13:30 - 14:00",
    "14:00 - 14:30",
    "14:30 - 15:00",
    "15:00 - 15:30",
    "15:30 - 16:00",
    "16:00 - 16:30",
  ];

  final Color _primaryColor = const Color(0xFF0D47A1);
  final Color _gradientStart = const Color(0xFF2196F3);
  final Color _gradientEnd = const Color(0xFF00BCD4);

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() {
    final currentUser = AuthService.getCurrentUser();
    if (currentUser == null) {
      setState(() => _isLoggedIn = false);
    } else {
      setState(() => _isLoggedIn = true);
      _loadUserInfo();
    }
  }

  void _loadUserInfo() {
    final currentUser = AuthService.getCurrentUser();
    if (currentUser != null) {
      _nameController.text = currentUser.fullName;
      _phoneController.text = currentUser.phone;
      _emailController.text = currentUser.email;
      _addressController.text = currentUser.address ?? '';

      if (widget.selectedPatient != null) {
        _nameController.text = widget.selectedPatient!.name;
        _phoneController.text = widget.selectedPatient!.phone;
        _emailController.text = currentUser.email;
        _addressController.text = widget.selectedPatient!.address;
      }
    }
  }

  void _showLoginRequiredDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.lock, color: Colors.orange),
            SizedBox(width: 10),
            Text('Yêu cầu đăng nhập'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10),
            Text('Vui lòng đăng nhập để đặt lịch khám',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Bạn cần đăng nhập để sử dụng chức năng này',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Quay lại'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Đăng nhập ngay'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _formatDate(DateTime date) {
    const days = ['Chủ nhật', 'Thứ hai', 'Thứ ba', 'Thứ tư', 'Thứ năm', 'Thứ sáu', 'Thứ bảy'];
    return '${days[date.weekday % 7]}, ${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  Future<bool> _isTimeSlotAvailable() async {
    if (selectedDoctor == null || selectedDate == null || selectedTimeSlot == null) {
      return true;
    }
    setState(() => _isCheckingAvailability = true);
    try {
      // TODO: Implement time slot availability check in AppointmentService
      return true;
    } catch (e) {
      return true;
    } finally {
      setState(() => _isCheckingAvailability = false);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF2196F3)),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        selectedTimeSlot = null;
      });
    }
  }

  String _generateBookingId() => "BK${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}";

  void _resetForm() {
    setState(() {
      selectedDoctor = null;
      selectedDate = null;
      selectedTimeSlot = null;
      selectedReason = null;
    });
  }

  Future<void> _submitBooking() async {
    final currentUser = AuthService.getCurrentUser();
    if (currentUser == null) {
      _showError("Vui lòng đăng nhập để đặt lịch");
      _showLoginRequiredDialog();
      return;
    }

    if (selectedDoctor == null) {
      _showError("Vui lòng chọn bác sĩ");
      return;
    }
    if (selectedDate == null) {
      _showError("Vui lòng chọn ngày khám");
      return;
    }
    if (selectedTimeSlot == null) {
      _showError("Vui lòng chọn giờ khám");
      return;
    }
    if (_nameController.text.trim().isEmpty) {
      _showError("Vui lòng nhập họ tên");
      return;
    }
    if (_phoneController.text.trim().isEmpty) {
      _showError("Vui lòng nhập số điện thoại");
      return;
    }
    if (selectedReason == null) {
      _showError("Vui lòng chọn lý do khám");
      return;
    }

    if (!await _isTimeSlotAvailable()) {
      _showError("Khung giờ này đã được đặt. Vui lòng chọn khung giờ khác");
      return;
    }

    setState(() => _isLoading = true);

    try {
      final appointment = AppointmentModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: currentUser.username,
        doctorId: selectedDoctor!.id.toString(),
        doctorName: "${selectedDoctor!.degree} ${selectedDoctor!.name}",
        appointmentDate: selectedDate!,
        timeSlot: selectedTimeSlot!,
        status: 'pending',
        price: selectedDoctor!.price.toDouble(),
        symptoms: selectedReason,
      );

      await AppointmentService.addAppointment(appointment);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Đặt lịch thành công!"), backgroundColor: Colors.green),
        );

        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BookingSuccessPage(bookingInfo: {
              "bookingId": _generateBookingId(),
              "doctorName": "${selectedDoctor!.degree} ${selectedDoctor!.name}",
              "specialty": selectedDoctor!.specialty,
              "date": DateFormat("dd/MM/yyyy").format(selectedDate!),
              "time": selectedTimeSlot,
              "patientName": _nameController.text.trim(),
              "phone": _phoneController.text.trim(),
              "reason": selectedReason,
              "price": selectedDoctor!.price.toDouble(),
              "location": "Phòng khám MediBook",
            }),
          ),
        );
        _resetForm();
      }
    } catch (e) {
      _showError("Lỗi khi lưu lịch hẹn: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
  );

  @override
  Widget build(BuildContext context) {
    if (!_isLoggedIn) {
      return Scaffold(
        appBar: AppBar(title: const Text("Đặt lịch khám"), centerTitle: true, backgroundColor: _primaryColor),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 100, height: 100, decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                  child: const Icon(Icons.lock_outline, size: 50, color: Colors.grey)),
              const SizedBox(height: 24),
              const Text('Yêu cầu đăng nhập', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              ElevatedButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())),
                  style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
                  child: const Text('Đăng nhập ngay')),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Đặt lịch khám"), centerTitle: true, backgroundColor: _primaryColor, foregroundColor: Colors.white),
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                _sectionTitle("Chọn bác sĩ"),
                DropdownButtonFormField<Doctor>(
                  value: selectedDoctor,
                  decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  hint: const Text("Chọn bác sĩ"),
                  items: DoctorData.getAllDoctors().map((doctor) => DropdownMenuItem(
                    value: doctor,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text("${doctor.degree} ${doctor.name}", style: const TextStyle(fontWeight: FontWeight.w500)),
                      Text(doctor.specialty, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ]),
                  )).toList(),
                  onChanged: (value) => setState(() { selectedDoctor = value; selectedTimeSlot = null; }),
                ),
                const SizedBox(height: 20),
                _sectionTitle("Ngày khám"),
                InkWell(
                  onTap: _pickDate,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      Icon(Icons.calendar_today, color: _gradientStart),
                      const SizedBox(width: 12),
                      Expanded(child: Text(selectedDate == null ? "Chọn ngày khám" : _formatDate(selectedDate!))),
                    ]),
                  ),
                ),
                const SizedBox(height: 20),
                _sectionTitle("Khung giờ"),
                Wrap(spacing: 10, runSpacing: 10, children: timeSlots.map((slot) => FilterChip(
                  label: Text(slot),
                  selected: selectedTimeSlot == slot,
                  onSelected: (_) => setState(() => selectedTimeSlot = slot),
                  backgroundColor: Colors.grey.shade100,
                  selectedColor: _gradientStart.withOpacity(0.2),
                )).toList()),
                const SizedBox(height: 20),
                _sectionTitle("Thông tin bệnh nhân"),
                TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Họ tên *", border: OutlineInputBorder())),
                const SizedBox(height: 12),
                TextField(controller: _phoneController, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Số điện thoại *", border: OutlineInputBorder())),
                const SizedBox(height: 12),
                TextField(controller: _emailController, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder())),
                const SizedBox(height: 12),
                TextField(controller: _addressController, decoration: const InputDecoration(labelText: "Địa chỉ", border: OutlineInputBorder())),
                const SizedBox(height: 20),
                _sectionTitle("Lý do khám"),
                DropdownButtonFormField<String>(
                  value: selectedReason,
                  decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  hint: const Text("Chọn lý do khám"),
                  items: reasons.map((reason) => DropdownMenuItem(value: reason, child: Text(reason))).toList(),
                  onChanged: (value) => setState(() => selectedReason = value),
                ),
                const SizedBox(height: 20),
                if (selectedDoctor != null) Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(gradient: LinearGradient(colors: [_gradientStart, _gradientEnd]), borderRadius: BorderRadius.circular(12)),
                  child: Row(children: [
                    const Icon(Icons.payments, color: Colors.white),
                    const SizedBox(width: 10),
                    Text("${NumberFormat('#,###').format(selectedDoctor!.price)} VNĐ", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  ]),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity, height: 55,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submitBooking,
                    style: ElevatedButton.styleFrom(backgroundColor: _primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    child: _isLoading ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white)) : const Text("Xác nhận đặt lịch", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ]),
            ),
          ),
        ),
        if (_isCheckingAvailability) Container(color: Colors.black.withOpacity(0.5), child: const Center(child: Card(child: Padding(padding: EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [CircularProgressIndicator(), SizedBox(height: 16), Text('Đang kiểm tra lịch trống...')]))))),
      ]),
    );
  }
}