// lib/pages/payment/payment_history_page.dart
import 'package:flutter/material.dart';
import 'package:khambenh/models/payment.dart';
import 'package:khambenh/models/payment_data.dart';

class PaymentHistoryPage extends StatefulWidget {
  const PaymentHistoryPage({super.key});

  @override
  State<PaymentHistoryPage> createState() => _PaymentHistoryPageState();
}

class _PaymentHistoryPageState extends State<PaymentHistoryPage> {
  String _searchQuery = '';
  String _selectedStatus = 'Tất cả';
  String _selectedMethod = 'Tất cả';
  DateTimeRange? _selectedDateRange;

  List<Payment> get _filteredPayments {
    List<Payment> payments = PaymentData.getPayments();

    // Lọc theo từ khóa tìm kiếm
    if (_searchQuery.isNotEmpty) {
      payments = payments
          .where((payment) =>
              payment.patientName
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()) ||
              payment.doctorName
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()) ||
              payment.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              payment.description
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // Lọc theo trạng thái
    if (_selectedStatus != 'Tất cả') {
      payments = payments
          .where((payment) => _getStatusText(payment.status) == _selectedStatus)
          .toList();
    }

    // Lọc theo phương thức thanh toán
    if (_selectedMethod != 'Tất cả') {
      payments = payments
          .where((payment) =>
              _getMethodName(payment.paymentMethod) == _selectedMethod)
          .toList();
    }

    // Lọc theo khoảng thời gian
    if (_selectedDateRange != null) {
      payments = payments
          .where((payment) =>
              payment.paymentDate.isAfter(_selectedDateRange!.start) &&
              payment.paymentDate.isBefore(
                  _selectedDateRange!.end.add(const Duration(days: 1))))
          .toList();
    }

    // Sắp xếp theo ngày mới nhất
    payments.sort((a, b) => b.paymentDate.compareTo(a.paymentDate));

    return payments;
  }

  @override
  Widget build(BuildContext context) {
    final filteredPayments = _filteredPayments;
    final stats = PaymentData.getPaymentStatistics();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Lịch sử thanh toán',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.blue,
        elevation: 1,
        actions: [
          // Nút thống kê
          IconButton(
            onPressed: _showStatisticsDialog,
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Thống kê',
          ),
          // Nút lọc
          IconButton(
            onPressed: _showFilterDialog,
            icon: const Icon(Icons.filter_list),
            tooltip: 'Lọc',
          ),
        ],
      ),
      body: Column(
        children: [
          // Thanh tìm kiếm
          _buildSearchBar(),

          // Bộ lọc nhanh
          _buildQuickFilters(),

          // Thống kê nhanh
          _buildQuickStats(stats),

          // Danh sách thanh toán
          Expanded(
            child: filteredPayments.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredPayments.length,
                    itemBuilder: (context, index) {
                      return _buildPaymentCard(filteredPayments[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: 'Tìm kiếm theo tên bệnh nhân, bác sĩ, mã giao dịch...',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                )
              : null,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildQuickFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          // Bộ lọc trạng thái
          _buildFilterChip(
            label: 'Tất cả',
            isSelected: _selectedStatus == 'Tất cả',
            onSelected: () => setState(() => _selectedStatus = 'Tất cả'),
          ),
          _buildFilterChip(
            label: 'Đã thanh toán',
            isSelected: _selectedStatus == 'Đã thanh toán',
            onSelected: () => setState(() => _selectedStatus = 'Đã thanh toán'),
            color: Colors.green,
          ),
          _buildFilterChip(
            label: 'Chờ thanh toán',
            isSelected: _selectedStatus == 'Chờ thanh toán',
            onSelected: () =>
                setState(() => _selectedStatus = 'Chờ thanh toán'),
            color: Colors.orange,
          ),
          _buildFilterChip(
            label: 'Thất bại',
            isSelected: _selectedStatus == 'Thất bại',
            onSelected: () => setState(() => _selectedStatus = 'Thất bại'),
            color: Colors.red,
          ),
          const SizedBox(width: 8),

          // Bộ lọc phương thức
          _buildFilterChip(
            label: '📱 MoMo',
            isSelected: _selectedMethod == 'MoMo',
            onSelected: () => setState(() => _selectedMethod = 'MoMo'),
          ),
          _buildFilterChip(
            label: '🏦 Chuyển khoản',
            isSelected: _selectedMethod == 'Chuyển khoản',
            onSelected: () => setState(() => _selectedMethod = 'Chuyển khoản'),
          ),
          _buildFilterChip(
            label: '💵 Tiền mặt',
            isSelected: _selectedMethod == 'Tiền mặt',
            onSelected: () => setState(() => _selectedMethod = 'Tiền mặt'),
          ),
          _buildFilterChip(
            label: '💳 VNPay',
            isSelected: _selectedMethod == 'VNPay',
            onSelected: () => setState(() => _selectedMethod = 'VNPay'),
          ),
          _buildFilterChip(
            label: '💬 ZaloPay',
            isSelected: _selectedMethod == 'ZaloPay',
            onSelected: () => setState(() => _selectedMethod = 'ZaloPay'),
          ),

          // Bộ lọc thời gian
          if (_selectedDateRange != null)
            _buildFilterChip(
              label:
                  '${_formatDateShort(_selectedDateRange!.start)} - ${_formatDateShort(_selectedDateRange!.end)}',
              isSelected: true,
              onSelected: () => setState(() => _selectedDateRange = null),
              showClose: true,
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onSelected,
    Color color = Colors.blue,
    bool showClose = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onSelected(),
        backgroundColor: Colors.white,
        selectedColor: color.withOpacity(0.1),
        checkmarkColor: color,
        labelStyle: TextStyle(
          color: isSelected ? color : Colors.grey.shade700,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        avatar: showClose ? const Icon(Icons.close, size: 16) : null,
      ),
    );
  }

  Widget _buildQuickStats(Map<String, dynamic> stats) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickStatItem(
            'Tổng GD',
            stats['total'].toString(),
            Icons.receipt,
            Colors.blue,
          ),
          Container(
            width: 1,
            height: 30,
            color: Colors.grey.shade200,
          ),
          _buildQuickStatItem(
            'Thành công',
            stats['completed'].toString(),
            Icons.check_circle,
            Colors.green,
          ),
          Container(
            width: 1,
            height: 30,
            color: Colors.grey.shade200,
          ),
          _buildQuickStatItem(
            'Chờ',
            stats['pending'].toString(),
            Icons.pending,
            Colors.orange,
          ),
          Container(
            width: 1,
            height: 30,
            color: Colors.grey.shade200,
          ),
          _buildQuickStatItem(
            'Thất bại',
            stats['failed'].toString(),
            Icons.error,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatItem(
      String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          title,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildPaymentCard(Payment payment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showPaymentDetail(payment),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    // Avatar / Icon
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: _getStatusColor(payment.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getStatusIcon(payment.status),
                        color: _getStatusColor(payment.status),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Thông tin chính
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            payment.description,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${payment.patientName} • ${payment.doctorName}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.calendar_today,
                                  size: 12, color: Colors.grey.shade500),
                              const SizedBox(width: 4),
                              Text(
                                _formatDateTime(payment.paymentDate),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(Icons.payment,
                                  size: 12, color: Colors.grey.shade500),
                              const SizedBox(width: 4),
                              Text(
                                _getMethodName(payment.paymentMethod),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Số tiền và trạng thái
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${payment.amount.toStringAsFixed(0)}đ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: payment.status == PaymentStatus.completed
                                ? Colors.green
                                : payment.status == PaymentStatus.pending
                                    ? Colors.orange
                                    : Colors.red,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getStatusColor(payment.status)
                                .withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _getStatusText(payment.status),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _getStatusColor(payment.status),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Mã giao dịch (nếu có)
                if (payment.transactionId != null) ...[
                  const SizedBox(height: 12),
                  Divider(color: Colors.grey.shade200, height: 1),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.receipt_long,
                          size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 6),
                      Text(
                        'Mã GD: ${payment.transactionId}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'Không có giao dịch nào',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Hãy đặt lịch khám để tạo giao dịch',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _searchQuery = '';
                _selectedStatus = 'Tất cả';
                _selectedMethod = 'Tất cả';
                _selectedDateRange = null;
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Đặt lại bộ lọc'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Lọc nâng cao'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Khoảng thời gian:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ListTile(
                title: Text(_selectedDateRange == null
                    ? 'Chọn khoảng thời gian'
                    : '${_formatDateShort(_selectedDateRange!.start)} - ${_formatDateShort(_selectedDateRange!.end)}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final range = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                    initialDateRange: _selectedDateRange,
                  );
                  if (range != null) {
                    setState(() => _selectedDateRange = range);
                  }
                  Navigator.pop(context);
                  _showFilterDialog();
                },
              ),
              if (_selectedDateRange != null)
                TextButton(
                  onPressed: () => setState(() => _selectedDateRange = null),
                  child: const Text('Xóa bộ lọc thời gian'),
                ),
              const Divider(),
              const Text('Trạng thái:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildFilterOption('Tất cả', _selectedStatus == 'Tất cả', () {
                    setState(() => _selectedStatus = 'Tất cả');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption(
                      'Đã thanh toán', _selectedStatus == 'Đã thanh toán', () {
                    setState(() => _selectedStatus = 'Đã thanh toán');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption(
                      'Chờ thanh toán', _selectedStatus == 'Chờ thanh toán',
                      () {
                    setState(() => _selectedStatus = 'Chờ thanh toán');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption('Thất bại', _selectedStatus == 'Thất bại',
                      () {
                    setState(() => _selectedStatus = 'Thất bại');
                    Navigator.pop(context);
                  }),
                ],
              ),
              const Divider(),
              const Text('Phương thức:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildFilterOption('Tất cả', _selectedMethod == 'Tất cả', () {
                    setState(() => _selectedMethod = 'Tất cả');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption('MoMo', _selectedMethod == 'MoMo', () {
                    setState(() => _selectedMethod = 'MoMo');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption(
                      'Chuyển khoản', _selectedMethod == 'Chuyển khoản', () {
                    setState(() => _selectedMethod = 'Chuyển khoản');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption('Tiền mặt', _selectedMethod == 'Tiền mặt',
                      () {
                    setState(() => _selectedMethod = 'Tiền mặt');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption('VNPay', _selectedMethod == 'VNPay', () {
                    setState(() => _selectedMethod = 'VNPay');
                    Navigator.pop(context);
                  }),
                  _buildFilterOption('ZaloPay', _selectedMethod == 'ZaloPay',
                      () {
                    setState(() => _selectedMethod = 'ZaloPay');
                    Navigator.pop(context);
                  }),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedStatus = 'Tất cả';
                _selectedMethod = 'Tất cả';
                _selectedDateRange = null;
              });
              Navigator.pop(context);
            },
            child: const Text('Đặt lại'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  void _showStatisticsDialog() {
    final stats = PaymentData.getPaymentStatistics();
    final revenueByMethod = PaymentData.getRevenueByPaymentMethod();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thống kê thanh toán'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tổng quan
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text('Tổng doanh thu',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      '${stats['totalRevenue'].toStringAsFixed(0)}đ',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Chi tiết
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      'Số giao dịch',
                      stats['total'].toString(),
                      Icons.receipt,
                      Colors.blue,
                    ),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      'Thành công',
                      stats['completed'].toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      'Chờ xử lý',
                      stats['pending'].toString(),
                      Icons.pending,
                      Colors.orange,
                    ),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      'Thất bại',
                      stats['failed'].toString(),
                      Icons.error,
                      Colors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              const Text('Doanh thu theo phương thức:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...revenueByMethod.entries
                  .map((entry) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Icon(_getMethodIcon(entry.key),
                                size: 20, color: Colors.grey.shade600),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(_getMethodName(entry.key)),
                            ),
                            Text(
                              '${entry.value.toStringAsFixed(0)}đ',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  void _showPaymentDetail(Payment payment) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 50,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: _getStatusColor(payment.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _getStatusIcon(payment.status),
                    color: _getStatusColor(payment.status),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        payment.description,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color:
                              _getStatusColor(payment.status).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _getStatusText(payment.status),
                          style: TextStyle(
                            fontSize: 12,
                            color: _getStatusColor(payment.status),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            _buildDetailRow('Mã thanh toán', payment.id),
            _buildDetailRow('Mã lịch hẹn', payment.appointmentId),
            _buildDetailRow('Bệnh nhân', payment.patientName),
            _buildDetailRow('Bác sĩ', payment.doctorName),
            _buildDetailRow('Số tiền', '${payment.amount.toStringAsFixed(0)}đ'),
            _buildDetailRow(
                'Phương thức', _getMethodName(payment.paymentMethod)),
            _buildDetailRow(
                'Ngày thanh toán', _formatDateTime(payment.paymentDate)),
            if (payment.transactionId != null)
              _buildDetailRow('Mã giao dịch', payment.transactionId!),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Đóng'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterOption(String label, bool isSelected, VoidCallback onTap) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      backgroundColor: Colors.grey.shade100,
      selectedColor: Colors.blue.shade100,
    );
  }

  // Helper functions
  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _formatDateShort(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _getMethodName(String method) {
    switch (method) {
      case 'momo':
        return 'MoMo';
      case 'bankTransfer':
        return 'Chuyển khoản';
      case 'cash':
        return 'Tiền mặt';
      case 'vnpay':
        return 'VNPay';
      case 'zalopay':
        return 'ZaloPay';
      default:
        return method;
    }
  }

  IconData _getMethodIcon(String method) {
    switch (method) {
      case 'momo':
        return Icons.qr_code;
      case 'bankTransfer':
        return Icons.account_balance;
      case 'cash':
        return Icons.money;
      case 'vnpay':
        return Icons.credit_card;
      case 'zalopay':
        return Icons.chat;
      default:
        return Icons.payment;
    }
  }

  String _getStatusText(String status) {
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'completed':
        return Icons.check_circle;
      case 'pending':
        return Icons.pending;
      case 'failed':
        return Icons.error;
      default:
        return Icons.payment;
    }
  }
}
