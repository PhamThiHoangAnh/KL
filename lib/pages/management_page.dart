import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';

// ==================== MODELS ====================
class Doctor {
  int id;
  String name;
  String degree;
  String specialty;
  String experience;
  int experienceYears;
  String phone;
  String email;
  String password;
  int price;
  String imageUrl;
  String bio; // mô tả
  String gender; // giới tính: Nam, Nữ, Khác
  String qualification;
  String addressLine1;
  String addressLine2;

  Doctor({
    required this.id,
    required this.name,
    required this.degree,
    required this.specialty,
    required this.experience,
    this.experienceYears = 0,
    required this.phone,
    required this.email,
    this.password = '',
    required this.price,
    this.imageUrl = '',
    this.bio = '',
    this.gender = '',
    this.qualification = '',
    this.addressLine1 = '',
    this.addressLine2 = '',
  });
}

class Patient {
  int id;
  String name;
  String phone;
  String address;
  String birthDate;
  String gender;
  String email;
  String imageUrl;

  Patient({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.birthDate,
    required this.gender,
    required this.email,
    this.imageUrl = '',
  });
}

class Appointment {
  int id;
  int doctorId;
  int patientId;
  String date;
  String time;
  String status;
  String symptoms;

  Appointment({
    required this.id,
    required this.doctorId,
    required this.patientId,
    required this.date,
    required this.time,
    required this.status,
    required this.symptoms,
  });
}

class Payment {
  int id;
  String patientName;
  String doctorName;
  double amount;
  DateTime paymentDate;
  String paymentMethod;
  String status;
  String description;

  Payment({
    required this.id,
    required this.patientName,
    required this.doctorName,
    required this.amount,
    required this.paymentDate,
    required this.paymentMethod,
    required this.status,
    required this.description,
  });
}

// ==================== DATABASE SERVICE ====================
class DatabaseService {
  static List<Doctor> _doctors = [];
  static List<Patient> _patients = [];
  static List<Appointment> _appointments = [];
  static List<Payment> _payments = [];
  static int _nextDoctorId = 17;
  static int _nextPatientId = 16;
  static int _nextAppointmentId = 9;
  static int _nextPaymentId = 2;

  static void initData() {
    _doctors = [
      Doctor(
          id: 1,
          name: "Trần Bá Hiếu",
          degree: "Tiến Sĩ",
          specialty: "Tim Mạch",
          experience: "10 năm",
          experienceYears: 10,
          phone: "0901111111",
          email: "hieu.tran@hospital.com",
          price: 70000,
          imageUrl: "assets/images/doctor1.png",
          bio:
              "Bác sĩ tim mạch hàng đầu, nhiều năm kinh nghiệm trong điều trị bệnh lý tim mạch",
          gender: "Nam",
          qualification: "Tiến sĩ Y khoa",
          addressLine1: "Bệnh viện Đa khoa",
          addressLine2: "Tầng 3"),
      Doctor(
          id: 2,
          name: "Lê Thanh Bình",
          degree: "Tiến Sĩ",
          specialty: "Tim Mạch",
          experience: "10 năm",
          experienceYears: 10,
          phone: "0902222222",
          email: "binh.le@hospital.com",
          price: 70000,
          imageUrl: "assets/images/doctor2.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 3,
          name: "Vũ Kim Chi",
          degree: "Tiến Sĩ",
          specialty: "Tim Mạch",
          experience: "7 năm",
          experienceYears: 7,
          phone: "0903333333",
          email: "chi.vu@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor3.png",
          bio: "",
          gender: "Nữ"),
      Doctor(
          id: 4,
          name: "Phạm Trần Linh",
          degree: "Tiến Sĩ",
          specialty: "Tim Mạch",
          experience: "7 năm",
          experienceYears: 7,
          phone: "0904444444",
          email: "linh.pham@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor4.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 5,
          name: "Nguyễn Thị Hoa",
          degree: "BSCKII",
          specialty: "Tim Mạch",
          experience: "5 năm",
          experienceYears: 5,
          phone: "0905555555",
          email: "hoa.nguyen@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor5.png",
          bio: "",
          gender: "Nữ"),
      Doctor(
          id: 6,
          name: "Nguyễn Mậu Thực",
          degree: "Thạc Sĩ",
          specialty: "Y Học Cổ Truyền",
          experience: "5 năm",
          experienceYears: 5,
          phone: "0906666666",
          email: "thuc.nguyen@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor6.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 7,
          name: "Nguyễn Minh Trang",
          degree: "BSCKII",
          specialty: "Y Học Cổ Truyền",
          experience: "3 năm",
          experienceYears: 3,
          phone: "0907777777",
          email: "trang.nguyen@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor7.png",
          bio: "",
          gender: "Nữ"),
      Doctor(
          id: 8,
          name: "Phạm Phương Đông",
          degree: "BSCKI",
          specialty: "Y Học Cổ Truyền",
          experience: "3 năm",
          experienceYears: 3,
          phone: "0908888888",
          email: "dong.pham@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor8.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 9,
          name: "Nguyễn Thành Nam",
          degree: "Tiến Sĩ",
          specialty: "Nhi Khoa",
          experience: "10 năm",
          experienceYears: 10,
          phone: "0909999999",
          email: "nam.nguyen@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor9.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 10,
          name: "Phạm Công Khắc",
          degree: "BSCKII",
          specialty: "Nhi Khoa",
          experience: "10 năm",
          experienceYears: 10,
          phone: "0910000000",
          email: "khac.pham@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor10.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 11,
          name: "Lê Sỹ Hùng",
          degree: "BSCKII",
          specialty: "Nhi Khoa",
          experience: "7 năm",
          experienceYears: 7,
          phone: "0911111111",
          email: "hung.le@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor11.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 12,
          name: "Lê Công Định",
          degree: "Tiến Sĩ",
          specialty: "Tai Mũi Họng",
          experience: "10 năm",
          experienceYears: 10,
          phone: "0912222222",
          email: "dinh.le@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor12.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 13,
          name: "Vũ Trung Lương",
          degree: "Tiến Sĩ",
          specialty: "Tai Mũi Họng",
          experience: "7 năm",
          experienceYears: 7,
          phone: "0913333333",
          email: "luong.vu@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor13.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 14,
          name: "Đào Trung Dũng",
          degree: "Tiến Sĩ",
          specialty: "Tai Mũi Họng",
          experience: "7 năm",
          experienceYears: 7,
          phone: "0914444444",
          email: "dung.dao@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor14.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 15,
          name: "Đồng Văn Thành",
          degree: "Tiến Sĩ",
          specialty: "Nội Tổng Hợp",
          experience: "7 năm",
          experienceYears: 7,
          phone: "0915555555",
          email: "thanh.dong@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor15.png",
          bio: "",
          gender: "Nam"),
      Doctor(
          id: 16,
          name: "Đào Hùng Hạnh",
          degree: "PGS.Tiến Sĩ",
          specialty: "Nội Tổng Hợp",
          experience: "10 năm",
          experienceYears: 10,
          phone: "0916666666",
          email: "hanh.dao@hospital.com",
          price: 50000,
          imageUrl: "assets/images/doctor16.png",
          bio: "",
          gender: "Nam"),
    ];

    _patients = [
      Patient(
          id: 1,
          name: "Nguyễn Văn An",
          phone: "0901111111",
          address: "Huế",
          birthDate: "1985-05-15",
          gender: "Nam",
          email: "an.nguyen@email.com"),
      Patient(
          id: 2,
          name: "Trần Thị Thanh Bình",
          phone: "0902222222",
          address: "Đà Nẵng",
          birthDate: "1990-08-20",
          gender: "Nữ",
          email: "binh.tran@email.com"),
      Patient(
          id: 3,
          name: "Bùi Văn Cường",
          phone: "0903333333",
          address: "Hà Nội",
          birthDate: "1978-03-10",
          gender: "Nam",
          email: "cuong.bui@email.com"),
      Patient(
          id: 4,
          name: "Lê Đơn",
          phone: "0904444444",
          address: "Huế",
          birthDate: "1995-12-01",
          gender: "Nam",
          email: "don.le@email.com"),
      Patient(
          id: 5,
          name: "Lê Thị Huyền",
          phone: "0905555555",
          address: "Huế",
          birthDate: "1988-07-25",
          gender: "Nữ",
          email: "huyen.le@email.com"),
      Patient(
          id: 6,
          name: "Hoàng Thị Cẩm Nhung",
          phone: "0906666666",
          address: "Đà Nẵng",
          birthDate: "1992-04-18",
          gender: "Nữ",
          email: "nhung.hoang@email.com"),
      Patient(
          id: 7,
          name: "Hồ Văn Lâu",
          phone: "0907777777",
          address: "Huế",
          birthDate: "1980-11-30",
          gender: "Nam",
          email: "lau.ho@email.com"),
      Patient(
          id: 8,
          name: "Hoàng Đình Phòng",
          phone: "0908888888",
          address: "Quảng Trị",
          birthDate: "1975-09-05",
          gender: "Nam",
          email: "phong.hoang@email.com"),
      Patient(
          id: 9,
          name: "Võ Văn Linh",
          phone: "0356589905",
          address: "Bình Định",
          birthDate: "1998-06-12",
          gender: "Nam",
          email: "linh.vo@email.com"),
      Patient(
          id: 10,
          name: "Võ Duy Tứ",
          phone: "0789686756",
          address: "Quảng Trị",
          birthDate: "1983-02-28",
          gender: "Nam",
          email: "tu.vo@email.com"),
      Patient(
          id: 11,
          name: "Huỳnh Đình Ngọc",
          phone: "0867546464",
          address: "Huế",
          birthDate: "1993-10-14",
          gender: "Nam",
          email: "ngoc.huynh@email.com"),
      Patient(
          id: 12,
          name: "Lê Thị Ngọc Thanh",
          phone: "0986765675",
          address: "Đà Nẵng",
          birthDate: "1987-01-22",
          gender: "Nữ",
          email: "thanh.le@email.com"),
      Patient(
          id: 13,
          name: "Dương Văn Thuận",
          phone: "0688978878",
          address: "Bình Định",
          birthDate: "1970-04-07",
          gender: "Nam",
          email: "thuan.duong@email.com"),
      Patient(
          id: 14,
          name: "Hoàng Quốc Tiến",
          phone: "0766778888",
          address: "Huế",
          birthDate: "1991-09-03",
          gender: "Nam",
          email: "tien.hoang@email.com"),
      Patient(
          id: 15,
          name: "Trần Quý",
          phone: "0787568775",
          address: "Nghệ An",
          birthDate: "1984-12-19",
          gender: "Nam",
          email: "quy.tran@email.com"),
    ];

    _appointments = [
      Appointment(
          id: 1,
          doctorId: 1,
          patientId: 1,
          date: "2025-01-15",
          time: "09:00",
          status: "Đã khám",
          symptoms: "Đau đầu, sốt nhẹ"),
      Appointment(
          id: 2,
          doctorId: 2,
          patientId: 2,
          date: "2025-01-16",
          time: "10:00",
          status: "Đã khám",
          symptoms: "Ho kéo dài"),
      Appointment(
          id: 3,
          doctorId: 3,
          patientId: 3,
          date: "2025-01-17",
          time: "14:00",
          status: "Chờ khám",
          symptoms: "Đau bụng sau khi ăn"),
      Appointment(
          id: 4,
          doctorId: 4,
          patientId: 4,
          date: "2025-01-18",
          time: "15:00",
          status: "Hủy",
          symptoms: ""),
      Appointment(
          id: 5,
          doctorId: 5,
          patientId: 5,
          date: "2025-01-19",
          time: "08:30",
          status: "Đã khám",
          symptoms: "Chóng mặt, hoa mắt"),
      Appointment(
          id: 6,
          doctorId: 6,
          patientId: 6,
          date: "2025-01-20",
          time: "11:00",
          status: "Chờ khám",
          symptoms: "Đau lưng"),
      Appointment(
          id: 7,
          doctorId: 7,
          patientId: 7,
          date: "2025-01-21",
          time: "13:30",
          status: "Đã khám",
          symptoms: "Viêm họng"),
      Appointment(
          id: 8,
          doctorId: 8,
          patientId: 8,
          date: "2025-01-22",
          time: "16:00",
          status: "Chờ khám",
          symptoms: "Sốt cao"),
    ];

    _payments = [
      Payment(
          id: 1,
          patientName: "Nguyễn Văn An",
          doctorName: "Trần Bá Hiếu",
          amount: 70000,
          paymentDate: DateTime.now(),
          paymentMethod: "momo",
          status: "completed",
          description: "Khám tim mạch"),
    ];
  }

  static List<Doctor> getDoctors() => _doctors;
  static List<Patient> getPatients() => _patients;
  static List<Appointment> getAppointments() => _appointments;
  static List<Payment> getPayments() => _payments;

  static void addDoctor(Doctor doctor) {
    doctor.id = _nextDoctorId++;
    _doctors.add(doctor);
  }

  static void updateDoctor(int id, Doctor updated) {
    int idx = _doctors.indexWhere((d) => d.id == id);
    if (idx != -1) _doctors[idx] = updated;
  }

  static void deleteDoctor(int id) => _doctors.removeWhere((d) => d.id == id);

  static void addPatient(Patient patient) {
    patient.id = _nextPatientId++;
    _patients.add(patient);
  }

  static void updatePatient(int id, Patient updated) {
    int idx = _patients.indexWhere((p) => p.id == id);
    if (idx != -1) _patients[idx] = updated;
  }

  static void deletePatient(int id) => _patients.removeWhere((p) => p.id == id);

  static void addAppointment(Appointment a) {
    a.id = _nextAppointmentId++;
    _appointments.add(a);
  }

  static void updateAppointment(int id, Appointment updated) {
    int idx = _appointments.indexWhere((a) => a.id == id);
    if (idx != -1) _appointments[idx] = updated;
  }

  static void deleteAppointment(int id) =>
      _appointments.removeWhere((a) => a.id == id);

  static Doctor? getDoctorById(int id) {
    try {
      return _doctors.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  static Patient? getPatientById(int id) {
    try {
      return _patients.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}

// ==================== MAIN ====================
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quản lý bệnh viện',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: Colors.blue, useMaterial3: true, fontFamily: 'Roboto'),
      home: const ManagementPage(),
    );
  }
}

// ==================== MANAGEMENT PAGE ====================
class ManagementPage extends StatefulWidget {
  const ManagementPage({super.key});
  @override
  State<ManagementPage> createState() => _ManagementPageState();
}

class _ManagementPageState extends State<ManagementPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<int, String> _searchKeywords = {
    0: '',
    1: '',
    2: '',
    3: '',
    4: '',
    5: ''
  };

  void _switchTab(int index) => _tabController.animateTo(index);
  void _updateSearch(int index, String value) =>
      setState(() => _searchKeywords[index] = value);

  @override
  void initState() {
    super.initState();
    DatabaseService.initData();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Quản lý hệ thống",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "📊 Tổng quan", icon: Icon(Icons.dashboard)),
            Tab(text: "👨‍⚕️ Bác sĩ", icon: Icon(Icons.medical_services)),
            Tab(text: "👤 Bệnh nhân", icon: Icon(Icons.people)),
            Tab(text: "📅 Lịch hẹn", icon: Icon(Icons.calendar_month)),
            Tab(text: "📋 Hồ sơ bác sĩ", icon: Icon(Icons.folder)),
            Tab(text: "💰 Thanh toán", icon: Icon(Icons.payment)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          DashboardTab(
              searchKeyword: _searchKeywords[0]!, onStatTap: _switchTab),
          DoctorTab(
              searchKeyword: _searchKeywords[1]!,
              onSearch: (v) => _updateSearch(1, v)),
          PatientTab(
              searchKeyword: _searchKeywords[2]!,
              onSearch: (v) => _updateSearch(2, v)),
          AppointmentTab(
              searchKeyword: _searchKeywords[3]!,
              onSearch: (v) => _updateSearch(3, v)),
          DoctorProfileTab(
              searchKeyword: _searchKeywords[4]!,
              onSearch: (v) => _updateSearch(4, v)),
          PaymentTab(
              searchKeyword: _searchKeywords[5]!,
              onSearch: (v) => _updateSearch(5, v)),
        ],
      ),
    );
  }
}

// ==================== DASHBOARD TAB ====================
class DashboardTab extends StatelessWidget {
  final String searchKeyword;
  final void Function(int index)? onStatTap;
  const DashboardTab({super.key, required this.searchKeyword, this.onStatTap});

  @override
  Widget build(BuildContext context) {
    final doctors = DatabaseService.getDoctors();
    final appointments = DatabaseService.getAppointments();
    final patients = DatabaseService.getPatients();
    final recent = appointments.reversed.take(5).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              _statCard("Bác sĩ", doctors.length, Icons.medical_services,
                  const Color(0xFF2196F3), 1),
              const SizedBox(width: 16),
              _statCard("Cuộc hẹn", appointments.length, Icons.calendar_month,
                  const Color(0xFFFF9800), 3),
              const SizedBox(width: 16),
              _statCard("Người dùng", patients.length, Icons.people,
                  const Color(0xFF4CAF50), 2),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Cuộc hẹn mới nhất",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E))),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: recent.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final apt = recent[i];
                    final patient =
                        DatabaseService.getPatientById(apt.patientId);
                    final doctor = DatabaseService.getDoctorById(apt.doctorId);
                    Color statusColor = apt.status == "Đã khám"
                        ? Colors.green
                        : (apt.status == "Chờ khám"
                            ? Colors.orange
                            : Colors.red);
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                          backgroundColor: statusColor.withOpacity(0.1),
                          child: Icon(Icons.person, color: statusColor)),
                      title: Text(patient?.name ?? "Không rõ",
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                          "${DateFormat('dd/MM/yyyy').format(DateTime.parse(apt.date))} • ${doctor?.name ?? ''}",
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey.shade600)),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12)),
                        child: Text(apt.status,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: statusColor)),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(
      String title, int value, IconData icon, Color color, int tabIndex) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onStatTap?.call(tabIndex),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
              ]),
          child: Column(
            children: [
              Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: color.withOpacity(0.1), shape: BoxShape.circle),
                  child: Icon(icon, color: color, size: 28)),
              const SizedBox(height: 8),
              Text(value.toString(),
                  style: TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold, color: color)),
              const SizedBox(height: 4),
              Text(title,
                  style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== DOCTOR TAB ====================
class DoctorTab extends StatefulWidget {
  final String searchKeyword;
  final Function(String) onSearch;
  const DoctorTab(
      {super.key, required this.searchKeyword, required this.onSearch});
  @override
  State<DoctorTab> createState() => _DoctorTabState();
}

class _DoctorTabState extends State<DoctorTab> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.searchKeyword;
  }

  void _addDoctor() {
    showDialog(
        context: context,
        builder: (ctx) => AddDoctorDialog(onSave: (d) {
              DatabaseService.addDoctor(d);
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✅ Đã thêm bác sĩ")));
            }));
  }

  @override
  Widget build(BuildContext context) {
    List<Doctor> doctors = DatabaseService.getDoctors();
    if (widget.searchKeyword.isNotEmpty) {
      doctors = doctors
          .where((d) =>
              d.name
                  .toLowerCase()
                  .contains(widget.searchKeyword.toLowerCase()) ||
              d.specialty
                  .toLowerCase()
                  .contains(widget.searchKeyword.toLowerCase()))
          .toList();
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: widget.onSearch,
                  decoration: InputDecoration(
                    hintText: "🔍 Tìm bác sĩ theo tên hoặc chuyên khoa...",
                    prefixIcon:
                        const Icon(Icons.search, color: Color(0xFF0D47A1)),
                    suffixIcon: widget.searchKeyword.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              widget.onSearch('');
                            })
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              FloatingActionButton(
                  onPressed: _addDoctor,
                  backgroundColor: const Color(0xFF0D47A1),
                  child: const Icon(Icons.add),
                  mini: true),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: doctors.length,
            itemBuilder: (_, i) => DoctorCard(
                doctor: doctors[i], onRefresh: () => setState(() {})),
          ),
        ),
      ],
    );
  }
}

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  final VoidCallback onRefresh;
  const DoctorCard({super.key, required this.doctor, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => _showDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipOval(child: buildDoctorAvatar(doctor, 40)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                              color: const Color(0xFF0D47A1).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12)),
                          child: Text(doctor.degree,
                              style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF0D47A1))),
                        ),
                        const SizedBox(width: 8),
                        Text(doctor.name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text("${doctor.specialty} • ${doctor.experience}",
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade600)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.phone,
                            size: 12, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(doctor.phone,
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey.shade500)),
                        const SizedBox(width: 12),
                        Icon(Icons.monetization_on,
                            size: 12, color: Colors.green),
                        const SizedBox(width: 4),
                        Text("${doctor.price}đ",
                            style: TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      icon: const Icon(Icons.edit, color: Color(0xFF0D47A1)),
                      onPressed: () => showDialog(
                          context: context,
                          builder: (ctx) => EditDoctorDialog(
                              doctor: doctor, onRefresh: onRefresh))),
                  IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _showDelete(context)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    final appointments = DatabaseService.getAppointments()
        .where((a) => a.doctorId == doctor.id)
        .toList();
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Container(
          width: MediaQuery.of(ctx).size.width * 0.92,
          constraints: const BoxConstraints(maxWidth: 650, maxHeight: 750),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFF0D47A1), Color(0xFF00BCD4)]),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28))),
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    ClipOval(child: buildDoctorAvatar(doctor, 60)),
                    const SizedBox(height: 20),
                    Text(doctor.name,
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(30)),
                      child: Text("${doctor.degree} • ${doctor.specialty}",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Thông tin chi tiết",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A237E))),
                      const SizedBox(height: 16),
                      _infoRow(
                          Icons.work_history, "Kinh nghiệm", doctor.experience),
                      const Divider(height: 24),
                      _infoRow(Icons.phone, "Số điện thoại", doctor.phone),
                      const Divider(height: 24),
                      _infoRow(Icons.email, "Email", doctor.email),
                      const Divider(height: 24),
                      _infoRow(
                          Icons.monetization_on, "Giá khám", "${doctor.price}đ",
                          color: Colors.green),
                      const Divider(height: 24),
                      _infoRow(
                          Icons.person,
                          "Giới tính",
                          doctor.gender.isEmpty
                              ? "Chưa cập nhật"
                              : doctor.gender),
                      const Divider(height: 24),
                      _infoRow(Icons.badge, "Mã bác sĩ", "#${doctor.id}",
                          color: Colors.blueGrey),
                      if (doctor.bio.isNotEmpty) ...[
                        const Divider(height: 24),
                        _infoRow(Icons.description, "Mô tả", doctor.bio)
                      ],
                      if (doctor.qualification.isNotEmpty) ...[
                        const Divider(height: 24),
                        _infoRow(
                            Icons.verified, "Bảng cấp", doctor.qualification)
                      ],
                      if (doctor.addressLine1.isNotEmpty ||
                          doctor.addressLine2.isNotEmpty) ...[
                        const Divider(height: 24),
                        _infoRow(
                            Icons.location_on,
                            "Địa chỉ",
                            "${doctor.addressLine1} ${doctor.addressLine2}"
                                .trim())
                      ],
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month,
                              color: Color(0xFF0D47A1)),
                          const SizedBox(width: 8),
                          Text("Cuộc hẹn của bác sĩ (${appointments.length})",
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A237E))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (appointments.isEmpty)
                        Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(16)),
                            child: const Center(
                                child: Text("Chưa có cuộc hẹn nào",
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontStyle: FontStyle.italic))))
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: appointments.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (_, i) {
                            final a = appointments[i];
                            final p =
                                DatabaseService.getPatientById(a.patientId);
                            Color statusColor = a.status == "Đã khám"
                                ? Colors.green
                                : (a.status == "Chờ khám"
                                    ? Colors.orange
                                    : Colors.red);
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: statusColor.withOpacity(0.1),
                                  child: Icon(Icons.person,
                                      color: statusColor, size: 22)),
                              title: Text(p?.name ?? "Không xác định",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15)),
                              subtitle: Text(
                                  "${DateFormat('dd/MM/yyyy').format(DateTime.parse(a.date))} • ${a.time}"),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(16)),
                                child: Text(a.status,
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: statusColor)),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D47A1),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16))),
                    child: const Text("Đóng",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value,
      {Color color = Colors.black87}) {
    return Row(
      children: [
        Container(
            width: 45,
            child: Icon(icon, color: const Color(0xFF0D47A1), size: 24)),
        const SizedBox(width: 12),
        SizedBox(
            width: 110,
            child: Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                    fontSize: 14))),
        Expanded(
            child: Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.w500, fontSize: 14, color: color))),
      ],
    );
  }

  void _showDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Xác nhận xóa"),
        content: Text("Xóa bác sĩ ${doctor.name}?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              DatabaseService.deleteDoctor(doctor.id);
              Navigator.pop(ctx);
              onRefresh();
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("🗑️ Đã xóa bác sĩ")));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }
}

// ==================== PATIENT TAB ====================
class PatientTab extends StatefulWidget {
  final String searchKeyword;
  final Function(String) onSearch;
  const PatientTab(
      {super.key, required this.searchKeyword, required this.onSearch});
  @override
  State<PatientTab> createState() => _PatientTabState();
}

class _PatientTabState extends State<PatientTab> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.searchKeyword;
  }

  void _addPatient() {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final addressCtrl = TextEditingController();
    final birthCtrl = TextEditingController();
    final genderCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Row(children: [
          Icon(Icons.person_add, color: Color(0xFF0D47A1)),
          SizedBox(width: 8),
          Text("Thêm bệnh nhân mới",
              style: TextStyle(fontWeight: FontWeight.bold))
        ]),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _textField(nameCtrl, "Họ tên *", Icons.person, true),
              const SizedBox(height: 12),
              _textField(phoneCtrl, "SĐT", Icons.phone),
              _textField(addressCtrl, "Địa chỉ", Icons.location_on),
              _textField(birthCtrl, "Ngày sinh (YYYY-MM-DD)", Icons.cake),
              _textField(genderCtrl, "Giới tính", Icons.wc),
              _textField(emailCtrl, "Email", Icons.email),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Vui lòng nhập họ tên")));
                return;
              }
              DatabaseService.addPatient(Patient(
                id: 0,
                name: nameCtrl.text,
                phone: phoneCtrl.text,
                address: addressCtrl.text,
                birthDate: birthCtrl.text,
                gender: genderCtrl.text,
                email: emailCtrl.text,
              ));
              Navigator.pop(ctx);
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✅ Đã thêm bệnh nhân")));
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D47A1)),
            child: const Text("Thêm"),
          ),
        ],
      ),
    );
  }

  Widget _textField(TextEditingController ctrl, String label, IconData icon,
      [bool required = false]) {
    return TextFormField(
      controller: ctrl,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      validator: required
          ? (v) => v == null || v.isEmpty ? "Vui lòng nhập" : null
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Patient> patients = DatabaseService.getPatients();
    if (widget.searchKeyword.isNotEmpty) {
      patients = patients
          .where((p) =>
              p.name.toLowerCase().contains(widget.searchKeyword.toLowerCase()))
          .toList();
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: widget.onSearch,
                  decoration: InputDecoration(
                    hintText: "🔍 Tìm bệnh nhân theo tên...",
                    prefixIcon:
                        const Icon(Icons.search, color: Color(0xFF0D47A1)),
                    suffixIcon: widget.searchKeyword.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              widget.onSearch('');
                            })
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              FloatingActionButton(
                  onPressed: _addPatient,
                  backgroundColor: const Color(0xFF0D47A1),
                  child: const Icon(Icons.add),
                  mini: true),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: patients.length,
            itemBuilder: (_, i) => PatientCard(
                patient: patients[i], onRefresh: () => setState(() {})),
          ),
        ),
      ],
    );
  }
}

class PatientCard extends StatelessWidget {
  final Patient patient;
  final VoidCallback onRefresh;
  const PatientCard(
      {super.key, required this.patient, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => _showDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.green.shade100,
                  child: Text(patient.name[0],
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(patient.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text("📞 ${patient.phone}  •  📍 ${patient.address}",
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade600)),
                    const SizedBox(height: 2),
                    Text("🎂 ${patient.birthDate}  •  ${patient.gender}",
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade500)),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      icon: const Icon(Icons.edit, color: Color(0xFF0D47A1)),
                      onPressed: () => _showEdit(context)),
                  IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _showDelete(context)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    final appointments = DatabaseService.getAppointments()
        .where((a) => a.patientId == patient.id)
        .toList();
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Container(
          width: MediaQuery.of(ctx).size.width * 0.92,
          constraints: const BoxConstraints(maxWidth: 650, maxHeight: 750),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFF0D47A1), Color(0xFF00BCD4)]),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28))),
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white,
                        child: Text(patient.name[0],
                            style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0D47A1)))),
                    const SizedBox(height: 20),
                    Text(patient.name,
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 8),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(30)),
                        child: Text(patient.gender,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.white))),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Thông tin chi tiết",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A237E))),
                      const SizedBox(height: 16),
                      _infoRow(Icons.phone, "Số điện thoại", patient.phone),
                      const Divider(height: 24),
                      _infoRow(Icons.location_on, "Địa chỉ", patient.address),
                      const Divider(height: 24),
                      _infoRow(Icons.cake, "Ngày sinh", patient.birthDate),
                      const Divider(height: 24),
                      _infoRow(Icons.email, "Email", patient.email),
                      const Divider(height: 24),
                      _infoRow(Icons.badge, "Mã bệnh nhân", "#${patient.id}",
                          color: Colors.blueGrey),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month,
                              color: Color(0xFF0D47A1)),
                          const SizedBox(width: 8),
                          Text(
                              "Lịch hẹn của bệnh nhân (${appointments.length})",
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A237E))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (appointments.isEmpty)
                        Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(16)),
                            child: const Center(
                                child: Text("Chưa có cuộc hẹn nào",
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontStyle: FontStyle.italic))))
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: appointments.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (_, i) {
                            final a = appointments[i];
                            final d = DatabaseService.getDoctorById(a.doctorId);
                            Color statusColor = a.status == "Đã khám"
                                ? Colors.green
                                : (a.status == "Chờ khám"
                                    ? Colors.orange
                                    : Colors.red);
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: statusColor.withOpacity(0.1),
                                  child: Icon(Icons.medical_services,
                                      color: statusColor, size: 22)),
                              title: Text(d?.name ?? "Không xác định",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15)),
                              subtitle: Text(
                                  "${DateFormat('dd/MM/yyyy').format(DateTime.parse(a.date))} • ${a.time}"),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(16)),
                                child: Text(a.status,
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: statusColor)),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D47A1),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16))),
                    child: const Text("Đóng",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value,
      {Color color = Colors.black87}) {
    return Row(
      children: [
        Container(
            width: 45,
            child: Icon(icon, color: const Color(0xFF0D47A1), size: 24)),
        const SizedBox(width: 12),
        SizedBox(
            width: 110,
            child: Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                    fontSize: 14))),
        Expanded(
            child: Text(value,
                style: TextStyle(
                    fontWeight: FontWeight.w500, fontSize: 14, color: color))),
      ],
    );
  }

  void _showEdit(BuildContext context) {
    final nameCtrl = TextEditingController(text: patient.name);
    final phoneCtrl = TextEditingController(text: patient.phone);
    final addressCtrl = TextEditingController(text: patient.address);
    final birthCtrl = TextEditingController(text: patient.birthDate);
    final genderCtrl = TextEditingController(text: patient.gender);
    final emailCtrl = TextEditingController(text: patient.email);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text("Sửa thông tin bệnh nhân",
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _editField(nameCtrl, "Họ tên"),
              const SizedBox(height: 8),
              _editField(phoneCtrl, "SĐT"),
              _editField(addressCtrl, "Địa chỉ"),
              _editField(birthCtrl, "Ngày sinh"),
              _editField(genderCtrl, "Giới tính"),
              _editField(emailCtrl, "Email"),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              DatabaseService.updatePatient(
                  patient.id,
                  Patient(
                    id: patient.id,
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
                    address: addressCtrl.text,
                    birthDate: birthCtrl.text,
                    gender: genderCtrl.text,
                    email: emailCtrl.text,
                  ));
              Navigator.pop(ctx);
              onRefresh();
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✅ Đã cập nhật bệnh nhân")));
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D47A1)),
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  Widget _editField(TextEditingController ctrl, String label) {
    return TextField(
        controller: ctrl,
        decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12)));
  }

  void _showDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Xác nhận xóa"),
        content: Text("Xóa bệnh nhân ${patient.name}?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              DatabaseService.deletePatient(patient.id);
              Navigator.pop(ctx);
              onRefresh();
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("🗑️ Đã xóa bệnh nhân")));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }
}

// ==================== APPOINTMENT TAB ====================
class AppointmentTab extends StatefulWidget {
  final String searchKeyword;
  final Function(String) onSearch;
  const AppointmentTab(
      {super.key, required this.searchKeyword, required this.onSearch});
  @override
  State<AppointmentTab> createState() => _AppointmentTabState();
}

class _AppointmentTabState extends State<AppointmentTab> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.searchKeyword;
  }

  void _addAppointment() {
    showDialog(
        context: context,
        builder: (ctx) => AddEditAppointmentDialog(onSave: (newAppointment) {
              DatabaseService.addAppointment(newAppointment);
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✅ Đã thêm lịch hẹn")));
            }));
  }

  @override
  Widget build(BuildContext context) {
    List<Appointment> appointments = DatabaseService.getAppointments();
    if (widget.searchKeyword.isNotEmpty) {
      appointments = appointments.where((a) {
        final d = DatabaseService.getDoctorById(a.doctorId);
        final p = DatabaseService.getPatientById(a.patientId);
        return (d?.name
                    .toLowerCase()
                    .contains(widget.searchKeyword.toLowerCase()) ??
                false) ||
            (p?.name
                    .toLowerCase()
                    .contains(widget.searchKeyword.toLowerCase()) ??
                false);
      }).toList();
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: widget.onSearch,
                  decoration: InputDecoration(
                    hintText: "🔍 Tìm theo tên bệnh nhân hoặc bác sĩ...",
                    prefixIcon:
                        const Icon(Icons.search, color: Color(0xFF0D47A1)),
                    suffixIcon: widget.searchKeyword.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              widget.onSearch('');
                            })
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              FloatingActionButton(
                  onPressed: _addAppointment,
                  backgroundColor: const Color(0xFF0D47A1),
                  child: const Icon(Icons.add),
                  mini: true),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appointments.length,
            itemBuilder: (_, i) {
              final a = appointments[i];
              final d = DatabaseService.getDoctorById(a.doctorId);
              final p = DatabaseService.getPatientById(a.patientId);
              return AppointmentCard(
                  appointment: a,
                  doctor: d,
                  patient: p,
                  onRefresh: () => setState(() {}));
            },
          ),
        ),
      ],
    );
  }
}

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final Doctor? doctor;
  final Patient? patient;
  final VoidCallback onRefresh;
  const AppointmentCard(
      {super.key,
      required this.appointment,
      required this.doctor,
      required this.patient,
      required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    Color statusColor = appointment.status == "Đã khám"
        ? Colors.green
        : (appointment.status == "Chờ khám" ? Colors.orange : Colors.red);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => _showDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                  backgroundColor: statusColor.withOpacity(0.1),
                  child: Icon(Icons.event, color: statusColor)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("${patient?.name ?? '?'} - ${doctor?.name ?? '?'}",
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                        "${appointment.date} • ${appointment.time} • ${appointment.symptoms}",
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      icon: const Icon(Icons.edit, color: Color(0xFF0D47A1)),
                      onPressed: () => showDialog(
                          context: context,
                          builder: (ctx) => AddEditAppointmentDialog(
                              appointment: appointment,
                              onSave: (updated) {
                                DatabaseService.updateAppointment(
                                    appointment.id, updated);
                                onRefresh();
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text("✅ Đã cập nhật lịch hẹn")));
                              }))),
                  IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _showDelete(context)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text("Chi tiết lịch hẹn",
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailItem(
                "Bệnh nhân", patient?.name ?? "Không xác định", Icons.person),
            const Divider(),
            _detailItem("Bác sĩ", doctor?.name ?? "Không xác định",
                Icons.medical_services),
            const Divider(),
            _detailItem(
                "Ngày khám",
                "${appointment.date} • ${appointment.time}",
                Icons.calendar_today),
            const Divider(),
            _detailItem(
                "Triệu chứng",
                appointment.symptoms.isEmpty
                    ? "Không có"
                    : appointment.symptoms,
                Icons.description),
            const Divider(),
            _detailItem("Trạng thái", appointment.status, Icons.info_outline,
                color: appointment.status == "Đã khám"
                    ? Colors.green
                    : (appointment.status == "Chờ khám"
                        ? Colors.orange
                        : Colors.red)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Đóng"))
        ],
      ),
    );
  }

  Widget _detailItem(String label, String value, IconData icon,
      {Color color = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF0D47A1)),
          const SizedBox(width: 12),
          SizedBox(
              width: 90,
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.grey))),
          Expanded(child: Text(value, style: TextStyle(color: color))),
        ],
      ),
    );
  }

  void _showDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Xác nhận xóa"),
        content: const Text("Bạn có chắc chắn muốn xóa lịch hẹn này?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              DatabaseService.deleteAppointment(appointment.id);
              Navigator.pop(ctx);
              onRefresh();
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("🗑️ Đã xóa lịch hẹn")));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }
}

class AddEditAppointmentDialog extends StatefulWidget {
  final Appointment? appointment;
  final Function(Appointment) onSave;
  const AddEditAppointmentDialog(
      {super.key, this.appointment, required this.onSave});

  @override
  State<AddEditAppointmentDialog> createState() =>
      _AddEditAppointmentDialogState();
}

class _AddEditAppointmentDialogState extends State<AddEditAppointmentDialog> {
  final _formKey = GlobalKey<FormState>();
  late int _doctorId;
  late int _patientId;
  late String _date;
  late String _time;
  late String _status;
  late String _symptoms;

  List<Doctor> _doctors = [];
  List<Patient> _patients = [];

  @override
  void initState() {
    super.initState();
    _doctors = DatabaseService.getDoctors();
    _patients = DatabaseService.getPatients();
    if (widget.appointment != null) {
      _doctorId = widget.appointment!.doctorId;
      _patientId = widget.appointment!.patientId;
      _date = widget.appointment!.date;
      _time = widget.appointment!.time;
      _status = widget.appointment!.status;
      _symptoms = widget.appointment!.symptoms;
    } else {
      _doctorId = _doctors.isNotEmpty ? _doctors.first.id : 0;
      _patientId = _patients.isNotEmpty ? _patients.first.id : 0;
      _date = DateFormat('yyyy-MM-dd').format(DateTime.now());
      _time = "09:00";
      _status = "Chờ khám";
      _symptoms = "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(widget.appointment == null ? "Thêm lịch hẹn" : "Sửa lịch hẹn",
          style: const TextStyle(fontWeight: FontWeight.bold)),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                value: _doctorId,
                decoration: const InputDecoration(
                    labelText: "Bác sĩ *", border: OutlineInputBorder()),
                items: _doctors
                    .map((d) =>
                        DropdownMenuItem(value: d.id, child: Text(d.name)))
                    .toList(),
                onChanged: (v) => setState(() => _doctorId = v!),
                validator: (v) => v == null ? "Chọn bác sĩ" : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: _patientId,
                decoration: const InputDecoration(
                    labelText: "Bệnh nhân *", border: OutlineInputBorder()),
                items: _patients
                    .map((p) =>
                        DropdownMenuItem(value: p.id, child: Text(p.name)))
                    .toList(),
                onChanged: (v) => setState(() => _patientId = v!),
                validator: (v) => v == null ? "Chọn bệnh nhân" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _date,
                decoration: const InputDecoration(
                    labelText: "Ngày (YYYY-MM-DD)",
                    border: OutlineInputBorder()),
                onChanged: (v) => _date = v,
                validator: (v) => v == null || v.isEmpty ? "Nhập ngày" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _time,
                decoration: const InputDecoration(
                    labelText: "Giờ (HH:MM)", border: OutlineInputBorder()),
                onChanged: (v) => _time = v,
                validator: (v) => v == null || v.isEmpty ? "Nhập giờ" : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(
                    labelText: "Trạng thái", border: OutlineInputBorder()),
                items: const ["Đã khám", "Chờ khám", "Hủy"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _status = v!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: _symptoms,
                decoration: const InputDecoration(
                    labelText: "Triệu chứng", border: OutlineInputBorder()),
                maxLines: 2,
                onChanged: (v) => _symptoms = v,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: const Text("Hủy")),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final appointment = Appointment(
                id: widget.appointment?.id ?? 0,
                doctorId: _doctorId,
                patientId: _patientId,
                date: _date,
                time: _time,
                status: _status,
                symptoms: _symptoms,
              );
              widget.onSave(appointment);
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0D47A1)),
          child: const Text("Lưu"),
        ),
      ],
    );
  }
}

// ==================== DOCTOR PROFILE TAB ====================
class DoctorProfileTab extends StatefulWidget {
  final String searchKeyword;
  final Function(String) onSearch;
  const DoctorProfileTab(
      {super.key, required this.searchKeyword, required this.onSearch});
  @override
  State<DoctorProfileTab> createState() => _DoctorProfileTabState();
}

class _DoctorProfileTabState extends State<DoctorProfileTab> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.searchKeyword;
  }

  @override
  Widget build(BuildContext context) {
    List<Doctor> doctors = DatabaseService.getDoctors();
    if (widget.searchKeyword.isNotEmpty) {
      doctors = doctors
          .where((d) =>
              d.name
                  .toLowerCase()
                  .contains(widget.searchKeyword.toLowerCase()) ||
              d.specialty
                  .toLowerCase()
                  .contains(widget.searchKeyword.toLowerCase()))
          .toList();
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchController,
            onChanged: widget.onSearch,
            decoration: InputDecoration(
              hintText: "🔍 Tìm bác sĩ theo tên hoặc chuyên khoa...",
              prefixIcon: const Icon(Icons.search, color: Color(0xFF0D47A1)),
              suffixIcon: widget.searchKeyword.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        widget.onSearch('');
                      })
                  : null,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: doctors.length,
            itemBuilder: (_, i) => DoctorProfileCard(doctor: doctors[i]),
          ),
        ),
      ],
    );
  }
}

class DoctorProfileCard extends StatelessWidget {
  final Doctor doctor;
  const DoctorProfileCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => _showFullProfile(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              ClipOval(child: buildDoctorAvatar(doctor, 45)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctor.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text("${doctor.degree} • ${doctor.specialty}",
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade600)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.work_history,
                            size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(doctor.experience,
                            style: const TextStyle(fontSize: 12)),
                        const SizedBox(width: 12),
                        const Icon(Icons.monetization_on,
                            size: 14, color: Colors.green),
                        const SizedBox(width: 4),
                        Text("${doctor.price}đ",
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right,
                  color: Color(0xFF0D47A1), size: 28),
            ],
          ),
        ),
      ),
    );
  }

  void _showFullProfile(BuildContext context) {
    final appointments = DatabaseService.getAppointments()
        .where((a) => a.doctorId == doctor.id)
        .toList();
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        child: Container(
          width: MediaQuery.of(ctx).size.width * 0.92,
          constraints: const BoxConstraints(maxWidth: 650, maxHeight: 750),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFF0D47A1), Color(0xFF00BCD4)]),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32))),
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 5),
                          boxShadow: [
                            BoxShadow(color: Colors.black26, blurRadius: 15)
                          ]),
                      child: ClipOval(child: buildDoctorAvatar(doctor, 70)),
                    ),
                    const SizedBox(height: 20),
                    Text(doctor.name,
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 8),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(30)),
                        child: Text("${doctor.degree} • ${doctor.specialty}",
                            style: const TextStyle(
                                fontSize: 16, color: Colors.white))),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.work_history,
                            size: 18, color: Colors.white70),
                        const SizedBox(width: 6),
                        Text(doctor.experience,
                            style: const TextStyle(
                                fontSize: 14, color: Colors.white70)),
                        const SizedBox(width: 20),
                        const Icon(Icons.monetization_on,
                            size: 18, color: Colors.white70),
                        const SizedBox(width: 6),
                        Text("${doctor.price}đ",
                            style: const TextStyle(
                                fontSize: 14, color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Thông tin liên hệ",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A237E))),
                      const SizedBox(height: 16),
                      _contactInfo(Icons.phone, "Điện thoại", doctor.phone),
                      _contactInfo(Icons.email, "Email", doctor.email),
                      _contactInfo(
                          Icons.location_on,
                          "Địa chỉ",
                          doctor.addressLine1.isNotEmpty ||
                                  doctor.addressLine2.isNotEmpty
                              ? "${doctor.addressLine1} ${doctor.addressLine2}"
                                  .trim()
                              : "Chưa cập nhật"),
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 16),
                      const Text("Thông tin chuyên môn",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A237E))),
                      const SizedBox(height: 16),
                      _detailRow(
                          "Bảng cấp",
                          doctor.qualification.isEmpty
                              ? "Chưa cập nhật"
                              : doctor.qualification),
                      _detailRow("Kinh nghiệm", doctor.experience),
                      _detailRow("Giá khám", "${doctor.price}đ",
                          color: Colors.green),
                      _detailRow(
                          "Giới tính",
                          doctor.gender.isEmpty
                              ? "Chưa cập nhật"
                              : doctor.gender),
                      if (doctor.bio.isNotEmpty)
                        _detailRow("Mô tả", doctor.bio, isLong: true),
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month,
                              color: Color(0xFF0D47A1)),
                          const SizedBox(width: 8),
                          Text("Lịch hẹn (${appointments.length})",
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A237E))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (appointments.isEmpty)
                        Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(16)),
                            child: const Center(
                                child: Text("Chưa có cuộc hẹn nào",
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontStyle: FontStyle.italic))))
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: appointments.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (_, i) {
                            final a = appointments[i];
                            final p =
                                DatabaseService.getPatientById(a.patientId);
                            Color statusColor = a.status == "Đã khám"
                                ? Colors.green
                                : (a.status == "Chờ khám"
                                    ? Colors.orange
                                    : Colors.red);
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: statusColor.withOpacity(0.1),
                                  child: Icon(Icons.person,
                                      color: statusColor, size: 22)),
                              title: Text(p?.name ?? "Không xác định",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15)),
                              subtitle: Text(
                                  "${DateFormat('dd/MM/yyyy').format(DateTime.parse(a.date))} • ${a.time}"),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(16)),
                                child: Text(a.status,
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: statusColor)),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D47A1),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16))),
                    child: const Text("Đóng",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactInfo(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: const Color(0xFF0D47A1).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 22, color: const Color(0xFF0D47A1))),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(label,
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
                const SizedBox(height: 4),
                Text(value,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w500))
              ])),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value,
      {Color color = Colors.black87, bool isLong = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 100,
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey))),
          Expanded(
              child: Text(value,
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500, color: color),
                  maxLines: isLong ? 10 : 1,
                  overflow:
                      isLong ? TextOverflow.visible : TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}

// ==================== PAYMENT TAB ====================
class PaymentTab extends StatelessWidget {
  final String searchKeyword;
  final Function(String) onSearch;
  const PaymentTab(
      {super.key, required this.searchKeyword, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    List<Payment> payments = DatabaseService.getPayments();
    if (searchKeyword.isNotEmpty) {
      payments = payments
          .where((p) =>
              p.patientName
                  .toLowerCase()
                  .contains(searchKeyword.toLowerCase()) ||
              p.doctorName.toLowerCase().contains(searchKeyword.toLowerCase()))
          .toList();
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: onSearch,
            decoration: InputDecoration(
              hintText: "🔍 Tìm theo tên bệnh nhân hoặc bác sĩ...",
              prefixIcon: const Icon(Icons.search, color: Color(0xFF0D47A1)),
              suffixIcon: searchKeyword.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => onSearch(''))
                  : null,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: payments.length,
            itemBuilder: (_, i) {
              final p = payments[i];
              Color statusColor = p.status == "completed"
                  ? Colors.green
                  : (p.status == "pending" ? Colors.orange : Colors.red);
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
                child: ListTile(
                  leading: CircleAvatar(
                      backgroundColor: statusColor.withOpacity(0.1),
                      child: Icon(Icons.payment, color: statusColor)),
                  title: Text("${p.patientName} - ${p.doctorName}",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      "${p.amount.toStringAsFixed(0)}đ • ${DateFormat('dd/MM/yyyy HH:mm').format(p.paymentDate)}"),
                  trailing: Chip(
                      label: Text(_statusText(p.status)),
                      backgroundColor: statusColor.withOpacity(0.2)),
                  onTap: () => _showDetail(context, p),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _statusText(String status) {
    switch (status) {
      case 'completed':
        return 'Đã thanh toán';
      case 'pending':
        return 'Chờ thanh toán';
      case 'failed':
        return 'Thất bại';
      default:
        return status;
    }
  }

  void _showDetail(BuildContext context, Payment p) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text("Chi tiết thanh toán",
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailItem("Mã GD", "${p.id}"),
            _detailItem("Bệnh nhân", p.patientName),
            _detailItem("Bác sĩ", p.doctorName),
            _detailItem("Số tiền", "${p.amount.toStringAsFixed(0)}đ"),
            _detailItem("Phương thức", p.paymentMethod),
            _detailItem(
                "Ngày", DateFormat('dd/MM/yyyy HH:mm').format(p.paymentDate)),
            _detailItem("Trạng thái", _statusText(p.status),
                color: p.status == "completed"
                    ? Colors.green
                    : (p.status == "pending" ? Colors.orange : Colors.red)),
            if (p.description.isNotEmpty) _detailItem("Mô tả", p.description),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Đóng"))
        ],
      ),
    );
  }

  Widget _detailItem(String label, String value,
      {Color color = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 90,
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.grey))),
          Expanded(child: Text(value, style: TextStyle(color: color))),
        ],
      ),
    );
  }
}

// ==================== COMMON HELPERS ====================
Widget buildDoctorAvatar(Doctor doctor, double radius) {
  final url = doctor.imageUrl;
  if (url.isEmpty) {
    return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.blue.shade100,
        child: Text(doctor.name[0],
            style: TextStyle(fontSize: radius, fontWeight: FontWeight.bold)));
  }
  if (url.startsWith('assets/'))
    return CircleAvatar(radius: radius, backgroundImage: AssetImage(url));
  if (url.startsWith('data:image')) {
    try {
      return CircleAvatar(
          radius: radius,
          backgroundImage: MemoryImage(base64Decode(url.split(',').last)));
    } catch (e) {}
  }
  if (url.startsWith('http'))
    return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(url),
        onBackgroundImageError: (_, __) {});
  return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.blue.shade100,
      child: Text(doctor.name[0],
          style: TextStyle(fontSize: radius, fontWeight: FontWeight.bold)));
}

// ==================== ADD/EDIT DOCTOR DIALOGS ====================
class AddDoctorDialog extends StatefulWidget {
  final Function(Doctor) onSave;
  const AddDoctorDialog({super.key, required this.onSave});
  @override
  State<AddDoctorDialog> createState() => _AddDoctorDialogState();
}

class _AddDoctorDialogState extends State<AddDoctorDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _expCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();
  final _specialtyCtrl = TextEditingController();
  final _qualificationCtrl = TextEditingController();
  final _address1Ctrl = TextEditingController();
  final _address2Ctrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _degreeCtrl = TextEditingController();
  final _genderCtrl = TextEditingController();
  String? _imageBase64;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(
          () => _imageBase64 = 'data:image/png;base64,${base64Encode(bytes)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFF0D47A1), Color(0xFF00BCD4)]),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28))),
                child: const Row(children: [
                  Icon(Icons.person_add, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Thêm bác sĩ',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white))
                ]),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Tải ảnh bác sĩ",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          height: 120,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.grey.shade50),
                          child: _imageBase64 != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.memory(
                                      base64Decode(
                                          _imageBase64!.split(',').last),
                                      fit: BoxFit.cover,
                                      width: double.infinity))
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                      Icon(Icons.cloud_upload,
                                          size: 40,
                                          color: Colors.grey.shade600),
                                      const SizedBox(height: 8),
                                      Text('Chọn ảnh từ thư viện',
                                          style: TextStyle(
                                              color: Colors.grey.shade600))
                                    ]),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildField(
                          _nameCtrl, 'Họ tên bác sĩ *', Icons.person, true),
                      _buildField(_emailCtrl, 'Email *', Icons.email, true,
                          keyboardType: TextInputType.emailAddress),
                      _buildField(_passwordCtrl, 'Mật khẩu', Icons.lock, false,
                          obscureText: true),
                      _buildField(_expCtrl, 'Kinh nghiệm (năm) *',
                          Icons.work_history, true,
                          keyboardType: TextInputType.number, validator: (v) {
                        if (v == null || v.isEmpty) return 'Vui lòng nhập';
                        final n = int.tryParse(v);
                        if (n == null || n <= 0) return 'Nhập số nguyên dương';
                        return null;
                      }),
                      _buildField(_priceCtrl, 'Phí khám (VNĐ) *',
                          Icons.monetization_on, true,
                          keyboardType: TextInputType.number, validator: (v) {
                        if (v == null || v.isEmpty) return 'Vui lòng nhập';
                        final n = int.tryParse(v);
                        if (n == null || n <= 0) return 'Nhập số nguyên dương';
                        return null;
                      }),
                      _buildField(
                          _bioCtrl, 'Mô tả về bác sĩ', Icons.description, false,
                          maxLines: 3),
                      _buildField(_specialtyCtrl, 'Chuyên khoa *',
                          Icons.medical_services, true),
                      _buildField(_qualificationCtrl, 'Bảng cấp',
                          Icons.verified, false),
                      _buildField(
                          _genderCtrl, 'Giới tính', Icons.person, false),
                      _buildField(
                          _address1Ctrl, 'Địa chỉ 1', Icons.location_on, false),
                      _buildField(
                          _address2Ctrl, 'Địa chỉ 2', Icons.location_on, false),
                      _buildField(
                          _phoneCtrl, 'Số điện thoại', Icons.phone, false),
                      _buildField(_degreeCtrl, 'Học vị (VD: Tiến sĩ)',
                          Icons.school, false),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Hủy",
                            style: TextStyle(color: Colors.grey))),
                    const SizedBox(width: 12),
                    ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D47A1)),
                        child: const Text("Thêm")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
      TextEditingController ctrl, String label, IconData icon, bool required,
      {TextInputType keyboardType = TextInputType.text,
      int maxLines = 1,
      bool obscureText = false,
      String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon, color: Colors.grey),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14)),
        validator: validator ??
            (required
                ? (v) => v == null || v.isEmpty ? "Vui lòng nhập $label" : null
                : null),
      ),
    );
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      widget.onSave(Doctor(
        id: 0,
        name: _nameCtrl.text,
        degree:
            _degreeCtrl.text.isNotEmpty ? _degreeCtrl.text : 'Chưa cập nhật',
        specialty: _specialtyCtrl.text,
        experience: '${_expCtrl.text} năm',
        experienceYears: int.tryParse(_expCtrl.text) ?? 0,
        phone: _phoneCtrl.text,
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
        price: int.tryParse(_priceCtrl.text) ?? 0,
        imageUrl: _imageBase64 ?? '',
        bio: _bioCtrl.text,
        gender: _genderCtrl.text,
        qualification: _qualificationCtrl.text,
        addressLine1: _address1Ctrl.text,
        addressLine2: _address2Ctrl.text,
      ));
      Navigator.pop(context);
    }
  }
}

class EditDoctorDialog extends StatefulWidget {
  final Doctor doctor;
  final VoidCallback onRefresh;
  const EditDoctorDialog(
      {super.key, required this.doctor, required this.onRefresh});
  @override
  State<EditDoctorDialog> createState() => _EditDoctorDialogState();
}

class _EditDoctorDialogState extends State<EditDoctorDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl,
      _emailCtrl,
      _passwordCtrl,
      _expCtrl,
      _priceCtrl,
      _bioCtrl,
      _specialtyCtrl,
      _qualificationCtrl,
      _address1Ctrl,
      _address2Ctrl,
      _phoneCtrl,
      _degreeCtrl,
      _genderCtrl;
  String? _imageBase64;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.doctor.name);
    _emailCtrl = TextEditingController(text: widget.doctor.email);
    _passwordCtrl = TextEditingController(text: widget.doctor.password);
    _expCtrl =
        TextEditingController(text: widget.doctor.experienceYears.toString());
    _priceCtrl = TextEditingController(text: widget.doctor.price.toString());
    _bioCtrl = TextEditingController(text: widget.doctor.bio);
    _specialtyCtrl = TextEditingController(text: widget.doctor.specialty);
    _qualificationCtrl =
        TextEditingController(text: widget.doctor.qualification);
    _address1Ctrl = TextEditingController(text: widget.doctor.addressLine1);
    _address2Ctrl = TextEditingController(text: widget.doctor.addressLine2);
    _phoneCtrl = TextEditingController(text: widget.doctor.phone);
    _degreeCtrl = TextEditingController(text: widget.doctor.degree);
    _genderCtrl = TextEditingController(text: widget.doctor.gender);
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(
          () => _imageBase64 = 'data:image/png;base64,${base64Encode(bytes)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFF0D47A1), Color(0xFF00BCD4)]),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28))),
                child: const Row(children: [
                  Icon(Icons.edit, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Sửa thông tin bác sĩ',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white))
                ]),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Tải ảnh bác sĩ",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          height: 120,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.grey.shade50),
                          child: _getPreview(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildField(
                          _nameCtrl, 'Họ tên bác sĩ *', Icons.person, true),
                      _buildField(_emailCtrl, 'Email *', Icons.email, true,
                          keyboardType: TextInputType.emailAddress),
                      _buildField(_passwordCtrl, 'Mật khẩu', Icons.lock, false,
                          obscureText: true),
                      _buildField(_expCtrl, 'Kinh nghiệm (năm) *',
                          Icons.work_history, true,
                          keyboardType: TextInputType.number, validator: (v) {
                        if (v == null || v.isEmpty) return 'Vui lòng nhập';
                        final n = int.tryParse(v);
                        if (n == null || n <= 0) return 'Nhập số nguyên dương';
                        return null;
                      }),
                      _buildField(_priceCtrl, 'Phí khám (VNĐ) *',
                          Icons.monetization_on, true,
                          keyboardType: TextInputType.number, validator: (v) {
                        if (v == null || v.isEmpty) return 'Vui lòng nhập';
                        final n = int.tryParse(v);
                        if (n == null || n <= 0) return 'Nhập số nguyên dương';
                        return null;
                      }),
                      _buildField(
                          _bioCtrl, 'Mô tả về bác sĩ', Icons.description, false,
                          maxLines: 3),
                      _buildField(_specialtyCtrl, 'Chuyên khoa *',
                          Icons.medical_services, true),
                      _buildField(_qualificationCtrl, 'Bảng cấp',
                          Icons.verified, false),
                      _buildField(
                          _genderCtrl, 'Giới tính', Icons.person, false),
                      _buildField(
                          _address1Ctrl, 'Địa chỉ 1', Icons.location_on, false),
                      _buildField(
                          _address2Ctrl, 'Địa chỉ 2', Icons.location_on, false),
                      _buildField(
                          _phoneCtrl, 'Số điện thoại', Icons.phone, false),
                      _buildField(_degreeCtrl, 'Học vị (VD: Tiến sĩ)',
                          Icons.school, false),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Hủy",
                            style: TextStyle(color: Colors.grey))),
                    const SizedBox(width: 12),
                    ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D47A1)),
                        child: const Text("Lưu")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getPreview() {
    if (_imageBase64 != null) {
      return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.memory(base64Decode(_imageBase64!.split(',').last),
              fit: BoxFit.cover, width: double.infinity));
    }
    if (widget.doctor.imageUrl.isNotEmpty) {
      if (widget.doctor.imageUrl.startsWith('assets/'))
        return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(widget.doctor.imageUrl,
                fit: BoxFit.cover, width: double.infinity));
      if (widget.doctor.imageUrl.startsWith('data:image'))
        return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
                base64Decode(widget.doctor.imageUrl.split(',').last),
                fit: BoxFit.cover,
                width: double.infinity));
      if (widget.doctor.imageUrl.startsWith('http'))
        return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(widget.doctor.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (_, __, ___) => const Icon(Icons.person)));
    }
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.cloud_upload, size: 40, color: Colors.grey.shade600),
      const SizedBox(height: 8),
      Text('Chọn ảnh từ thư viện',
          style: TextStyle(color: Colors.grey.shade600))
    ]);
  }

  Widget _buildField(
      TextEditingController ctrl, String label, IconData icon, bool required,
      {TextInputType keyboardType = TextInputType.text,
      int maxLines = 1,
      bool obscureText = false,
      String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon, color: Colors.grey),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14)),
        validator: validator ??
            (required
                ? (v) => v == null || v.isEmpty ? "Vui lòng nhập $label" : null
                : null),
      ),
    );
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      widget.doctor.name = _nameCtrl.text;
      widget.doctor.degree =
          _degreeCtrl.text.isNotEmpty ? _degreeCtrl.text : 'Chưa cập nhật';
      widget.doctor.specialty = _specialtyCtrl.text;
      widget.doctor.experience = '${_expCtrl.text} năm';
      widget.doctor.experienceYears = int.tryParse(_expCtrl.text) ?? 0;
      widget.doctor.phone = _phoneCtrl.text;
      widget.doctor.email = _emailCtrl.text;
      widget.doctor.password = _passwordCtrl.text;
      widget.doctor.price = int.tryParse(_priceCtrl.text) ?? 0;
      widget.doctor.imageUrl = _imageBase64 ?? widget.doctor.imageUrl;
      widget.doctor.bio = _bioCtrl.text;
      widget.doctor.gender = _genderCtrl.text;
      widget.doctor.qualification = _qualificationCtrl.text;
      widget.doctor.addressLine1 = _address1Ctrl.text;
      widget.doctor.addressLine2 = _address2Ctrl.text;
      DatabaseService.updateDoctor(widget.doctor.id, widget.doctor);
      widget.onRefresh();
      Navigator.pop(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("✅ Đã cập nhật bác sĩ")));
    }
  }
}
