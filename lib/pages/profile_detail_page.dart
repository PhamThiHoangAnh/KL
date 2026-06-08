// lib/pages/profile/profile_detail_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/profile_model.dart';

class ProfileDetailPage extends StatelessWidget {
  final UserProfile profile;
  final bool isDoctor;

  const ProfileDetailPage({
    super.key,
    required this.profile,
    this.isDoctor = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          isDoctor ? "Chi tiết bác sĩ" : "Chi tiết bệnh nhân",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildBasicInfo(),
            if (isDoctor) _buildDoctorInfo() else _buildPatientInfo(),
            _buildMedicalInfo(),
            if (!isDoctor) _buildEmergencyContact(),
            _buildActionButtons(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade700,
            Colors.blue.shade500,
            Colors.blue.shade400,
          ],
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.white,
              child: Icon(
                isDoctor ? Icons.medical_services : Icons.person,
                size: 60,
                color: Colors.blue.shade700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            profile.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              profile.roleName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
          if (isDoctor && profile.specialty != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                profile.specialty!,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isDoctor && profile.rating != null) ...[
                Icon(
                  Icons.star,
                  size: 18,
                  color: Colors.amber.shade400,
                ),
                const SizedBox(width: 4),
                Text(
                  "${profile.rating}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 16),
              ],
              const Icon(
                Icons.cake,
                size: 16,
                color: Colors.white70,
              ),
              const SizedBox(width: 4),
              Text(
                "${profile.age} tuổi",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfo() {
    return _buildCard(
      title: "Thông tin cơ bản",
      icon: Icons.person_outline,
      color: Colors.blue,
      children: [
        _buildInfoRow(
          Icons.person,
          "Họ và tên",
          profile.fullName,
        ),
        _buildInfoRow(
          Icons.email,
          "Email",
          profile.email,
        ),
        _buildInfoRow(
          Icons.phone,
          "Số điện thoại",
          profile.phone,
        ),
        _buildInfoRow(
          Icons.wc,
          "Giới tính",
          profile.gender,
        ),
        _buildInfoRow(
          Icons.calendar_today,
          "Ngày sinh",
          DateFormat('dd/MM/yyyy').format(profile.birthDate),
        ),
        _buildInfoRow(
          Icons.location_on,
          "Địa chỉ",
          profile.address,
          maxLines: 2,
        ),
      ],
    );
  }

  Widget _buildDoctorInfo() {
    return _buildCard(
      title: "Thông tin chuyên môn",
      icon: Icons.medical_services,
      color: Colors.blue,
      children: [
        _buildInfoRow(
          Icons.school,
          "Học vị",
          profile.degree ?? "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.local_hospital,
          "Chuyên khoa",
          profile.specialty ?? "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.work_history,
          "Kinh nghiệm",
          "${profile.experienceYears ?? 0} năm",
        ),
        _buildInfoRow(
          Icons.business,
          "Nơi công tác",
          profile.hospital ?? "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.verified,
          "Chứng chỉ hành nghề",
          profile.certificate ?? "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.people,
          "Số bệnh nhân",
          "${profile.totalPatients ?? 0} bệnh nhân",
        ),
        _buildStatRow(
          Icons.star,
          "Đánh giá",
          "${profile.rating ?? 0}/5",
          Colors.amber,
        ),
      ],
    );
  }

  Widget _buildPatientInfo() {
    return _buildCard(
      title: "Thông tin bệnh nhân",
      icon: Icons.health_and_safety,
      color: Colors.green,
      children: [
        _buildInfoRow(
          Icons.bloodtype,
          "Nhóm máu",
          profile.bloodType ?? "Chưa xác định",
        ),
        _buildInfoRow(
          Icons.straighten,
          "Chiều cao",
          profile.height != null ? "${profile.height} cm" : "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.monitor_weight,
          "Cân nặng",
          profile.weight != null ? "${profile.weight} kg" : "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.card_membership,
          "Số bảo hiểm",
          profile.insuranceNumber ?? "Không có",
        ),
        if (profile.allergies.isNotEmpty)
          _buildInfoRow(
            Icons.warning,
            "Dị ứng",
            profile.allergies.join(", "),
            color: Colors.orange,
            maxLines: 3,
          ),
      ],
    );
  }

  Widget _buildMedicalInfo() {
    if (isDoctor) return const SizedBox.shrink();

    return _buildCard(
      title: "Tiền sử bệnh",
      icon: Icons.history,
      color: Colors.purple,
      children: [
        _buildInfoRow(
          Icons.medical_information,
          "Tiền sử bệnh",
          profile.medicalHistory ?? "Không có tiền sử bệnh",
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildEmergencyContact() {
    return _buildCard(
      title: "Liên hệ khẩn cấp",
      icon: Icons.emergency,
      color: Colors.red,
      children: [
        _buildInfoRow(
          Icons.person,
          "Người liên hệ",
          profile.emergencyContact ?? "Chưa cập nhật",
        ),
        _buildInfoRow(
          Icons.phone,
          "Số điện thoại",
          profile.emergencyPhone ?? "Chưa cập nhật",
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Quay lại"),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          if (isDoctor)
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Chức năng đang phát triển"),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                icon: const Icon(Icons.calendar_month),
                label: const Text("Đặt lịch"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    Color? color,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 18,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value.isEmpty ? "Chưa cập nhật" : value,
              style: TextStyle(
                fontSize: 14,
                color: color ?? Colors.black87,
                fontWeight: color != null ? FontWeight.w500 : FontWeight.normal,
              ),
              maxLines: maxLines,
              overflow:
                  maxLines > 1 ? TextOverflow.visible : TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 18,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
