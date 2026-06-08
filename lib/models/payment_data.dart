// lib/models/payment_data.dart

import 'payment.dart';

class PaymentData {
  static List<Payment> getPayments() {
    return [
      Payment(
        id: 'PAY001',
        appointmentId: 'APT001',
        patientName: 'Nguyễn Văn An',
        doctorName: 'Trần Bá Hiếu',
        amount: 200000,
        paymentMethod: PaymentMethod.momo,
        status: PaymentStatus.completed,
        paymentDate: DateTime(2026, 3, 15, 10, 30),
        description: 'Khám bệnh thông thường - Tim mạch',
        transactionId: 'MOMO123456789',
      ),
      Payment(
        id: 'PAY002',
        appointmentId: 'APT002',
        patientName: 'Trần Thị Thanh Bình',
        doctorName: 'Nguyễn Mậu Thực',
        amount: 250000,
        paymentMethod: PaymentMethod.bankTransfer,
        status: PaymentStatus.completed,
        paymentDate: DateTime(2026, 3, 10, 14, 45),
        description: 'Tái khám định kỳ - Y học cổ truyền',
        transactionId: 'BANK987654321',
      ),
      Payment(
        id: 'PAY003',
        appointmentId: 'APT003',
        patientName: 'Lê Thị Huyền',
        doctorName: 'Lê Thị Huyền',
        amount: 300000,
        paymentMethod: PaymentMethod.cash,
        status: PaymentStatus.pending,
        paymentDate: DateTime(2026, 3, 20, 9, 0),
        description: 'Khám sức khỏe tổng quát - Răng hàm mặt',
      ),
      Payment(
        id: 'PAY004',
        appointmentId: 'APT004',
        patientName: 'Hoàng Thị Cẩm Nhung',
        doctorName: 'Hoàng Thị Cẩm Nhung',
        amount: 350000,
        paymentMethod: PaymentMethod.vnpay,
        status: PaymentStatus.completed,
        paymentDate: DateTime(2026, 3, 18, 15, 20),
        description: 'Khám nhi khoa - Tiêm chủng',
        transactionId: 'VNPAY55667788',
      ),
      Payment(
        id: 'PAY005',
        appointmentId: 'APT005',
        patientName: 'Võ Văn Linh',
        doctorName: 'Võ Văn Linh',
        amount: 500000,
        paymentMethod: PaymentMethod.zalopay,
        status: PaymentStatus.completed,
        paymentDate: DateTime(2026, 3, 12, 8, 15),
        description: 'Khám tim mạch - Điện tim đồ',
        transactionId: 'ZALO99887766',
      ),
      Payment(
        id: 'PAY006',
        appointmentId: 'APT006',
        patientName: 'Bùi Văn Cường',
        doctorName: 'Bùi Văn Cường',
        amount: 180000,
        paymentMethod: PaymentMethod.cash,
        status: PaymentStatus.pending,
        paymentDate: DateTime(2026, 3, 22, 11, 0),
        description: 'Khám da liễu - Điều trị mụn',
      ),
      Payment(
        id: 'PAY007',
        appointmentId: 'APT007',
        patientName: 'Lê Đơn',
        doctorName: 'Lê Công Định',
        amount: 220000,
        paymentMethod: PaymentMethod.momo,
        status: PaymentStatus.completed,
        paymentDate: DateTime(2026, 3, 5, 13, 30),
        description: 'Khám tai mũi họng - Viêm xoang',
        transactionId: 'MOMO44556677',
      ),
      Payment(
        id: 'PAY008',
        appointmentId: 'APT008',
        patientName: 'Hoàng Đình Phòng',
        doctorName: 'Nguyễn Thành Nam',
        amount: 280000,
        paymentMethod: PaymentMethod.bankTransfer,
        status: PaymentStatus.failed,
        paymentDate: DateTime(2026, 3, 8, 9, 45),
        description: 'Khám nhi khoa - Sốt siêu vi',
        transactionId: 'BANK11223344',
      ),
      Payment(
        id: 'PAY009',
        appointmentId: 'APT009',
        patientName: 'Hồ Văn Lâu',
        doctorName: 'Nguyễn Mậu Thực',
        amount: 400000,
        paymentMethod: PaymentMethod.cash,
        status: PaymentStatus.completed,
        paymentDate: DateTime(2026, 3, 25, 14, 0),
        description: 'Điều trị đau thần kinh tọa',
      ),
      Payment(
        id: 'PAY010',
        appointmentId: 'APT010',
        patientName: 'Dương Văn Thuận',
        doctorName: 'Đồng Văn Thành',
        amount: 320000,
        paymentMethod: PaymentMethod.vnpay,
        status: PaymentStatus.pending,
        paymentDate: DateTime(2026, 3, 28, 10, 30),
        description: 'Khám nội tổng hợp - Tiểu đường',
        transactionId: 'VNPAY99887766',
      ),
    ];
  }

  static List<Payment> getPaymentsByPatient(String patientName) {
    return getPayments()
        .where((p) =>
            p.patientName.toLowerCase().contains(patientName.toLowerCase()))
        .toList();
  }

  static List<Payment> getPaymentsByStatus(String status) {
    if (status == 'Tất cả') return getPayments();
    return getPayments().where((p) => p.status == status).toList();
  }

  static List<dynamic> getRecentPayments({int limit = 5}) {
    final payments = List.from(getPayments());
    payments.sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
    return payments.take(limit).toList();
  }

  static double getTotalRevenue() {
    return getPayments()
        .where((p) => p.status == PaymentStatus.completed)
        .fold(0, (sum, item) => sum + item.amount);
  }

  static double getPendingAmount() {
    return getPayments()
        .where((p) => p.status == PaymentStatus.pending)
        .fold(0, (sum, item) => sum + item.amount);
  }

  static Map<String, dynamic> getPaymentStatistics() {
    final payments = getPayments();
    return {
      'total': payments.length,
      'completed':
          payments.where((p) => p.status == PaymentStatus.completed).length,
      'pending':
          payments.where((p) => p.status == PaymentStatus.pending).length,
      'failed': payments.where((p) => p.status == PaymentStatus.failed).length,
      'totalRevenue': getTotalRevenue(),
      'pendingAmount': getPendingAmount(),
    };
  }

  static Map<String, double> getRevenueByPaymentMethod() {
    Map<String, double> revenue = {};
    for (var payment in getPayments()) {
      if (payment.status == PaymentStatus.completed) {
        revenue[payment.paymentMethod] =
            (revenue[payment.paymentMethod] ?? 0) + payment.amount;
      }
    }
    return revenue;
  }

  static Map<String, double> getRevenueByMonth() {
    Map<String, double> revenue = {};
    for (var payment in getPayments()) {
      if (payment.status == PaymentStatus.completed) {
        String monthYear =
            '${payment.paymentDate.month}/${payment.paymentDate.year}';
        revenue[monthYear] = (revenue[monthYear] ?? 0) + payment.amount;
      }
    }
    return revenue;
  }
}
