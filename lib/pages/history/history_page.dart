// lib/pages/history/history_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:khambenh/models/appointment_service.dart';
import 'package:khambenh/services/auth_service.dart';
import 'package:khambenh/models/appointment_model.dart';

class HistoryPage extends StatefulWidget {
  final int? patientId;

  const HistoryPage({super.key, this.patientId});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage>
    with SingleTickerProviderStateMixin {
  String _searchKeyword = '';
  String _selectedStatus = 'Tất cả';
  List<AppointmentModel> _allAppointments = [];
  List<AppointmentModel> _filteredAppointments = [];
  late TabController _tabController;

  final List<String> _statusFilters = [
    'Tất cả',
    'Đã khám',
    'Đã xác nhận',
    'Chờ khám',
    'Đã hủy'
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadAppointments();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadAppointments() {
    final currentUser = AuthService.getCurrentUser();
    if (currentUser != null) {
      _allAppointments =
          AppointmentService.getAppointmentsByUser(currentUser.username);
      _applyFilters();
      setState(() {});
    }
  }

  void _applyFilters() {
    setState(() {
      _filteredAppointments = List.from(_allAppointments);

      if (_selectedStatus != 'Tất cả') {
        String? statusFilter;
        switch (_selectedStatus) {
          case 'Đã khám':
            statusFilter = 'completed';
            break;
          case 'Đã xác nhận':
            statusFilter = 'confirmed';
            break;
          case 'Chờ khám':
            statusFilter = 'pending';
            break;
          case 'Đã hủy':
            statusFilter = 'cancelled';
            break;
        }

        if (statusFilter != null) {
          _filteredAppointments = _filteredAppointments
              .where((apt) => apt.status == statusFilter)
              .toList();
        }
      }

      if (_searchKeyword.isNotEmpty) {
        _filteredAppointments = _filteredAppointments
            .where((apt) => apt.doctorName
                .toLowerCase()
                .contains(_searchKeyword.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = AuthService.getCurrentUser();
    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Lịch sử khám bệnh')),
        body: const Center(child: Text('Vui lòng đăng nhập')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Lịch sử khám bệnh',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.arrow_back_ios, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.search, size: 20),
            ),
            onPressed: () => _showSearchDialog(),
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.filter_list, size: 20),
            ),
            onPressed: () => _showFilterDialog(),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildStatusChips(),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.blue.shade700,
              unselectedLabelColor: Colors.grey.shade500,
              indicatorColor: Colors.blue.shade700,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: 'Tất cả', icon: Icon(Icons.list_alt)),
                Tab(text: 'Thống kê', icon: Icon(Icons.analytics)),
              ],
            ),
          ),
          Expanded(
            child: _filteredAppointments.isEmpty
                ? _buildEmptyState()
                : TabBarView(
                    controller: _tabController,
                    children: [
                      ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _filteredAppointments.length,
                        itemBuilder: (context, index) {
                          return _buildHistoryCard(
                              _filteredAppointments[index]);
                        },
                      ),
                      _buildStatisticsTab(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Tìm kiếm theo tên bác sĩ...',
          hintStyle: TextStyle(color: Colors.grey.shade400),
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search, color: Colors.grey.shade500),
          suffixIcon: _searchKeyword.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.close, color: Colors.grey.shade500),
                  onPressed: () {
                    setState(() {
                      _searchKeyword = '';
                      _applyFilters();
                    });
                  },
                )
              : null,
        ),
        onChanged: (value) {
          setState(() {
            _searchKeyword = value;
            _applyFilters();
          });
        },
      ),
    );
  }

  Widget _buildStatusChips() {
    return Container(
      height: 45,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _statusFilters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final status = _statusFilters[index];
          final isSelected = _selectedStatus == status;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedStatus = status;
                _applyFilters();
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue.shade700 : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color:
                      isSelected ? Colors.blue.shade700 : Colors.grey.shade300,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : [],
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHistoryCard(AppointmentModel apt) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showDetailDialog(apt),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: apt.statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: apt.statusColor),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getStatusIcon(apt.status),
                            size: 12,
                            color: apt.statusColor,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            apt.statusText,
                            style: TextStyle(
                              fontSize: 11,
                              color: apt.statusColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.attach_money,
                              size: 14, color: Colors.green.shade700),
                          Text(
                            _formatPrice(apt.price),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade400, Colors.blue.shade700],
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text(
                          AuthService.getCurrentUser()
                                  ?.fullName
                                  .substring(0, 1)
                                  .toUpperCase() ??
                              'U',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AuthService.getCurrentUser()?.fullName ??
                                'Bệnh nhân',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.person_outline,
                                  size: 12, color: Colors.grey.shade500),
                              const SizedBox(width: 4),
                              Text(
                                apt.doctorName,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(height: 1, color: Colors.grey.shade100),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildInfoChip(Icons.calendar_today,
                        DateFormat('dd/MM/yyyy').format(apt.appointmentDate)),
                    const SizedBox(width: 12),
                    _buildInfoChip(Icons.access_time, apt.timeSlot),
                  ],
                ),
                const SizedBox(height: 12),
                if (apt.diagnosis != null)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.healing,
                            size: 16, color: Colors.blue.shade700),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Chẩn đoán: ${apt.diagnosis}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue.shade800,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.grey.shade600),
          const SizedBox(width: 4),
          Text(label,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700)),
        ],
      ),
    );
  }

  Widget _buildStatisticsTab() {
    if (_allAppointments.isEmpty) {
      return const Center(child: Text('Chưa có dữ liệu'));
    }

    final totalRevenue =
        _allAppointments.fold<double>(0, (sum, apt) => sum + apt.price);
    final completedCount =
        _allAppointments.where((apt) => apt.status == 'completed').length;
    final confirmedCount =
        _allAppointments.where((apt) => apt.status == 'confirmed').length;
    final pendingCount =
        _allAppointments.where((apt) => apt.status == 'pending').length;
    final cancelledCount =
        _allAppointments.where((apt) => apt.status == 'cancelled').length;

    Map<String, int> doctorStats = {};
    for (var apt in _allAppointments) {
      doctorStats[apt.doctorName] = (doctorStats[apt.doctorName] ?? 0) + 1;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              _buildStatCard('Doanh thu', _formatPrice(totalRevenue),
                  Icons.attach_money, Colors.green, 0.3),
              const SizedBox(width: 12),
              _buildStatCard('Đã khám', completedCount.toString(),
                  Icons.check_circle, Colors.blue, 0.3),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatCard('Đã xác nhận', confirmedCount.toString(),
                  Icons.medical_services, Colors.orange, 0.3),
              const SizedBox(width: 12),
              _buildStatCard('Chờ khám', pendingCount.toString(), Icons.pending,
                  Colors.red, 0.2),
              const SizedBox(width: 12),
              _buildStatCard('Đã hủy', cancelledCount.toString(), Icons.cancel,
                  Colors.grey, 0.2),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Thống kê theo bác sĩ',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  ...doctorStats.entries.map((entry) {
                    final percentage =
                        (entry.value / _allAppointments.length * 100)
                            .toStringAsFixed(1);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                  child: Text(entry.key,
                                      style: const TextStyle(fontSize: 14))),
                              Text('${entry.value} lần',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: entry.value / _allAppointments.length,
                            backgroundColor: Colors.grey.shade200,
                            valueColor:
                                AlwaysStoppedAnimation(Colors.blue.shade400),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          const SizedBox(height: 4),
                          Text('$percentage%',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.grey.shade500)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color, double flex) {
    return Expanded(
      flex: (flex * 100).toInt(),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                  const SizedBox(height: 2),
                  Text(value,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: color)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetailDialog(AppointmentModel apt) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2))),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(20),
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [
                                Colors.blue.shade400,
                                Colors.blue.shade700
                              ]),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.medical_information,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Chi tiết lần khám',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold)),
                                Text('Mã khám: ${apt.id}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade600)),
                              ],
                            ),
                          ),
                          IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => Navigator.pop(context)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDetailSection('Thông tin cơ bản', [
                        _buildDetailRow(
                            'Bệnh nhân',
                            AuthService.getCurrentUser()?.fullName ??
                                'Bệnh nhân',
                            Icons.person),
                        _buildDetailRow(
                            'Bác sĩ', apt.doctorName, Icons.medical_services),
                        _buildDetailRow(
                            'Ngày khám',
                            '${DateFormat('dd/MM/yyyy').format(apt.appointmentDate)} lúc ${apt.timeSlot}',
                            Icons.calendar_today),
                        _buildDetailRow(
                            'Trạng thái', apt.statusText, Icons.info,
                            status: true, statusColor: apt.statusColor),
                        _buildDetailRow('Giá khám', _formatPrice(apt.price),
                            Icons.attach_money),
                      ]),
                      if (apt.symptoms != null) ...[
                        const SizedBox(height: 16),
                        _buildDetailSection('Triệu chứng', [
                          _buildDetailRow(
                              'Triệu chứng', apt.symptoms!, Icons.sick),
                        ]),
                      ],
                      if (apt.diagnosis != null) ...[
                        const SizedBox(height: 16),
                        _buildDetailSection('Chẩn đoán', [
                          _buildDetailRow(
                              'Kết luận', apt.diagnosis!, Icons.healing),
                        ]),
                      ],
                      if (apt.prescription != null) ...[
                        const SizedBox(height: 16),
                        _buildDetailSection('Đơn thuốc', [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.medication,
                                    size: 20, color: Colors.green.shade700),
                                const SizedBox(width: 12),
                                Expanded(
                                    child: Text(apt.prescription!,
                                        style: const TextStyle(height: 1.5))),
                              ],
                            ),
                          ),
                        ]),
                      ],
                      if (apt.notes != null && apt.notes!.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _buildDetailSection('Ghi chú', [
                          _buildDetailRow('Ghi chú', apt.notes!, Icons.note),
                        ]),
                      ],
                      if (apt.followUpDate != null) ...[
                        const SizedBox(height: 16),
                        _buildDetailSection('Tái khám', [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                color: Colors.purple.shade50,
                                borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                Icon(Icons.calendar_month,
                                    color: Colors.purple.shade700),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text('Ngày tái khám dự kiến',
                                          style: TextStyle(fontSize: 12)),
                                      const SizedBox(height: 4),
                                      Text(
                                          DateFormat('dd/MM/yyyy')
                                              .format(apt.followUpDate!),
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ]),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade700,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('Đóng',
                              style: TextStyle(fontSize: 16)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.grey.shade50, borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...children,
        ]),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon,
      {bool status = false, Color? statusColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade500),
          const SizedBox(width: 12),
          SizedBox(
              width: 90,
              child: Text(label,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600))),
          const SizedBox(width: 12),
          Expanded(
            child: status
                ? Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                        color: statusColor?.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6)),
                    child: Text(value,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: statusColor)),
                  )
                : Text(value,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.grey.shade100, shape: BoxShape.circle),
            child: Icon(Icons.history, size: 60, color: Colors.grey.shade400),
          ),
          const SizedBox(height: 20),
          Text('Không có lịch sử khám bệnh',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700)),
          const SizedBox(height: 8),
          Text('Chưa có dữ liệu khám bệnh nào',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
        ],
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Tìm kiếm',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Nhập tên bác sĩ...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchKeyword = value;
                    _applyFilters();
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                      child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Hủy'))),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade700),
                      child: const Text('Đóng'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Lọc theo trạng thái',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ..._statusFilters.map((status) {
                return RadioListTile<String>(
                  title: Text(status),
                  value: status,
                  groupValue: _selectedStatus,
                  activeColor: Colors.blue.shade700,
                  onChanged: (value) {
                    setState(() {
                      _selectedStatus = value!;
                      _applyFilters();
                    });
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    final formatter = NumberFormat('#,###');
    return '${formatter.format(price)} VNĐ';
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'completed':
        return Icons.check_circle;
      case 'confirmed':
        return Icons.healing;
      case 'pending':
        return Icons.pending;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }
}
