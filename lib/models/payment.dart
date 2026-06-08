import 'package:flutter/material.dart';

class Payment {
  final String id;
  final String appointmentId;
  final String patientName;
  final String doctorName;
  final double amount;
  final String paymentMethod;
  final String status;
  final DateTime paymentDate;
  final String description;
  final String? transactionId;

  Payment({
    required this.id,
    required this.appointmentId,
    required this.patientName,
    required this.doctorName,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    required this.paymentDate,
    required this.description,
    this.transactionId,
  });

  String get formattedAmount {
    return '${amount.toStringAsFixed(0)} VNĐ';
  }

  String get formattedDate {
    return '${paymentDate.day}/${paymentDate.month}/${paymentDate.year} ${paymentDate.hour}:${paymentDate.minute.toString().padLeft(2, '0')}';
  }
}

class PaymentMethod {
  static const String cash = 'Tiền mặt';
  static const String bankTransfer = 'Chuyển khoản';
  static const String momo = 'MoMo';
  static const String zalopay = 'ZaloPay';
  static const String vnpay = 'VNPay';
  static const String creditCard = 'Thẻ tín dụng';

  static List<String> get methods => [
        cash,
        bankTransfer,
        momo,
        zalopay,
        vnpay,
        creditCard,
      ];

  static IconData getIcon(String method) {
    switch (method) {
      case 'Tiền mặt':
        return Icons.money;
      case 'Chuyển khoản':
        return Icons.account_balance;
      case 'MoMo':
        return Icons.qr_code;
      case 'ZaloPay':
        return Icons.chat;
      case 'VNPay':
        return Icons.payment;
      case 'Thẻ tín dụng':
        return Icons.credit_card;
      default:
        return Icons.payment;
    }
  }
}

class PaymentStatus {
  static const String pending = 'Chờ thanh toán';
  static const String completed = 'Đã thanh toán';
  static const String failed = 'Thanh toán thất bại';
  static const String refunded = 'Đã hoàn tiền';

  static Color getColor(String status) {
    switch (status) {
      case 'Chờ thanh toán':
        return Color(0xFFF59E0B);
      case 'Đã thanh toán':
        return Color(0xFF10B981);
      case 'Thanh toán thất bại':
        return Color(0xFFEF4444);
      case 'Đã hoàn tiền':
        return Color(0xFF8B5CF6);
      default:
        return Color(0xFF64748B);
    }
  }
}
