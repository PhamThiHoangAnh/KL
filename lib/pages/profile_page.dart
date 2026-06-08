// lib/pages/profile/profile_page.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/profile_model.dart';
import '../../services/auth_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late UserProfile profile;

  bool isEdit = false;

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;

  String gender = "Nam";

  DateTime birthDate = DateTime(
    1990,
    1,
    1,
  );

  @override
  void initState() {
    super.initState();

    loadData();
  }

  void loadData() {
    profile = ProfileData.getAdminProfile() ??
        ProfileData.getAllAdminsProfile().first;

    nameController = TextEditingController(
      text: profile.fullName,
    );

    emailController = TextEditingController(
      text: profile.email,
    );

    phoneController = TextEditingController(
      text: profile.phone,
    );

    addressController = TextEditingController(
      text: profile.address,
    );

    gender = profile.gender;

    birthDate = profile.birthDate;
  }

  Future<void> saveProfile() async {
    final update = UserProfile(
      id: profile.id,
      fullName: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      address: addressController.text,
      gender: gender,
      birthDate: birthDate,
      role: profile.role,
      department: profile.department,
      position: profile.position,
      adminLevel: profile.adminLevel,
      accessRights: profile.accessRights,
      permissions: profile.permissions,
    );

    await ProfileData.updateProfile(
      update,
    );

    setState(() {
      profile = update;

      isEdit = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Đã cập nhật hồ sơ",
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: birthDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        birthDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Hồ sơ cá nhân",
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              if (isEdit) {
                saveProfile();
              } else {
                setState(() {
                  isEdit = true;
                });
              }
            },
            icon: Icon(
              isEdit ? Icons.save : Icons.edit,
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          20,
        ),
        child: Column(
          children: [
            buildHeader(),
            const SizedBox(
              height: 20,
            ),
            buildCard(
              "Thông tin cá nhân",
              Icons.person,
              [
                buildTextField(
                  "Họ tên",
                  nameController,
                ),
                buildTextField(
                  "Email",
                  emailController,
                ),
                buildTextField(
                  "Điện thoại",
                  phoneController,
                ),
                buildTextField(
                  "Địa chỉ",
                  addressController,
                ),
                buildGender(),
                buildBirth(),
              ],
            ),
            buildCard(
              "Thông tin tài khoản",
              Icons.admin_panel_settings,
              [
                buildInfo(
                  "Vai trò",
                  profile.role,
                ),
                buildInfo(
                  "Phòng ban",
                  profile.department ?? "Quản trị",
                ),
                buildInfo(
                  "Chức vụ",
                  profile.position ?? "Admin",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        25,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue,
            Colors.blue.shade300,
          ],
        ),
        borderRadius: BorderRadius.circular(
          25,
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: Text(
              profile.fullName[0],
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            profile.fullName,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            profile.position ?? "Quản trị viên",
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 20,
      ),
      padding: const EdgeInsets.all(
        20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          20,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black12,
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Colors.blue,
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          ...children
        ],
      ),
    );
  }

  Widget buildTextField(
    String label,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 15,
      ),
      child: TextField(
        enabled: isEdit,
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              15,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildGender() {
    return DropdownButtonFormField<String>(
      value: gender,
      items: ["Nam", "Nữ", "Khác"]
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(e),
            ),
          )
          .toList(),
      onChanged: isEdit
          ? (String? v) {
              setState(() {
                gender = v ?? "Nam";
              });
            }
          : null,
      decoration: InputDecoration(
        labelText: "Giới tính",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            15,
          ),
        ),
      ),
    );
  }

  Widget buildBirth() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text(
        "Ngày sinh",
      ),
      subtitle: Text(
        DateFormat(
          "dd/MM/yyyy",
        ).format(
          birthDate,
        ),
      ),
      trailing: isEdit
          ? IconButton(
              onPressed: pickDate,
              icon: const Icon(
                Icons.calendar_month,
              ),
            )
          : null,
    );
  }

  Widget buildInfo(
    String title,
    String value,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      trailing: Text(value),
    );
  }
}
