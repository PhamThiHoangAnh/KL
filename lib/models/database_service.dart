// lib/services/database_service.dart
import 'dart:io';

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
  String bio;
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
  static int _nextDoctorId = 4;
  static int _nextPatientId = 3;
  static int _nextAppointmentId = 3;
  static int _nextPaymentId = 2;

  // Khởi tạo dữ liệu mẫu (phải gọi trước khi dùng)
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
        imageUrl: "https://randomuser.me/api/portraits/men/1.jpg",
        bio: "Bác sĩ tim mạch hàng đầu",
        qualification: "Tiến sĩ Y khoa",
        addressLine1: "Bệnh viện Đa khoa",
        addressLine2: "Tầng 3",
      ),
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
        imageUrl: "https://randomuser.me/api/portraits/men/2.jpg",
      ),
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
        imageUrl: "https://randomuser.me/api/portraits/women/3.jpg",
      ),
    ];

    _patients = [
      Patient(
        id: 1,
        name: "Nguyễn Văn An",
        phone: "0901111111",
        address: "Huế",
        birthDate: "1985-05-15",
        gender: "Nam",
        email: "an.nguyen@email.com",
        imageUrl: "https://randomuser.me/api/portraits/men/21.jpg",
      ),
      Patient(
        id: 2,
        name: "Trần Thị Thanh Bình",
        phone: "0902222222",
        address: "Đà Nẵng",
        birthDate: "1990-08-20",
        gender: "Nữ",
        email: "binh.tran@email.com",
        imageUrl: "https://randomuser.me/api/portraits/women/22.jpg",
      ),
    ];

    _appointments = [
      Appointment(
        id: 1,
        doctorId: 1,
        patientId: 1,
        date: "2025-01-15",
        time: "09:00",
        status: "Đã khám",
        symptoms: "Đau đầu, sốt nhẹ",
      ),
      Appointment(
        id: 2,
        doctorId: 2,
        patientId: 2,
        date: "2025-01-16",
        time: "10:00",
        status: "Chờ khám",
        symptoms: "Ho kéo dài",
      ),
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
        description: "Khám tim mạch",
      ),
    ];
  }

  // ==================== GETTERS ====================
  static List<Doctor> getDoctors() => _doctors;
  static List<Patient> getPatients() => _patients;
  static List<Appointment> getAppointments() => _appointments;
  static List<Payment> getPayments() => _payments;

  // ==================== DOCTOR CRUD ====================
  static void addDoctor(Doctor doctor) {
    doctor.id = _nextDoctorId++;
    _doctors.add(doctor);
  }

  static void updateDoctor(int id, Doctor updated) {
    int idx = _doctors.indexWhere((d) => d.id == id);
    if (idx != -1) _doctors[idx] = updated;
  }

  static void deleteDoctor(int id) {
    _doctors.removeWhere((d) => d.id == id);
  }

  static Doctor? getDoctorById(int id) {
    try {
      return _doctors.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  // ==================== PATIENT CRUD ====================
  static void addPatient(Patient patient) {
    patient.id = _nextPatientId++;
    _patients.add(patient);
  }

  static void updatePatient(int id, Patient updated) {
    int idx = _patients.indexWhere((p) => p.id == id);
    if (idx != -1) _patients[idx] = updated;
  }

  static void deletePatient(int id) {
    _patients.removeWhere((p) => p.id == id);
  }

  static Patient? getPatientById(int id) {
    try {
      return _patients.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  // ==================== APPOINTMENT CRUD ====================
  static void addAppointment(Appointment a) {
    a.id = _nextAppointmentId++;
    _appointments.add(a);
  }

  static void deleteAppointment(int id) {
    _appointments.removeWhere((a) => a.id == id);
  }

  // ==================== PAYMENT CRUD ====================
  static void addPayment(Payment p) {
    p.id = _nextPaymentId++;
    _payments.add(p);
  }
}
