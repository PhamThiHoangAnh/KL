import 'package:flutter/material.dart';

/// ================= MODEL =================
class Appointment {
  String doctor;
  String date;

  Appointment({required this.doctor, required this.date});
}

class Doctor {
  String name;
  Doctor({required this.name});
}

/// ================= PAGE =================
class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  /// ================= DATA =================
  List<Doctor> doctors = [
    Doctor(name: "BS Trần Quốc Tuấn"),
    Doctor(name: "BS Nguyễn Thị Lan"),
  ];

  List<Appointment> appointments = [];

  TextEditingController dateController = TextEditingController();
  String? selectedDoctor;

  /// ================= DATE PICKER =================
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        dateController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  /// ================= FORM (THÊM + SỬA) =================
  void showForm({int? index}) {
    if (index != null) {
      selectedDoctor = appointments[index].doctor;
      dateController.text = appointments[index].date;
    } else {
      selectedDoctor = null;
      dateController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(index == null ? "Thêm lịch khám" : "Sửa lịch khám"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// 👨‍⚕️ Dropdown
            DropdownButtonFormField<String>(
              initialValue: selectedDoctor,
              hint: const Text("Chọn bác sĩ"),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: doctors.map((d) {
                return DropdownMenuItem(
                  value: d.name,
                  child: Text(d.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedDoctor = value;
                });
              },
            ),

            const SizedBox(height: 10),

            /// 📅 Date
            TextField(
              controller: dateController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Ngày khám",
                border: OutlineInputBorder(),
              ),
              onTap: pickDate,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              dateController.clear();
              selectedDoctor = null;
            },
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedDoctor == null || dateController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Vui lòng nhập đầy đủ")),
                );
                return;
              }

              setState(() {
                if (index == null) {
                  /// ➕ THÊM
                  appointments.add(
                    Appointment(
                      doctor: selectedDoctor!,
                      date: dateController.text,
                    ),
                  );
                } else {
                  /// ✏️ SỬA
                  appointments[index] = Appointment(
                    doctor: selectedDoctor!,
                    date: dateController.text,
                  );
                }
              });

              Navigator.pop(context);

              dateController.clear();
              selectedDoctor = null;
            },
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  /// ================= DELETE =================
  void deleteAppointment(int index) {
    setState(() {
      appointments.removeAt(index);
    });
  }

  /// ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đặt lịch khám")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ➕ BUTTON ADD
            ElevatedButton(
              onPressed: () => showForm(),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Thêm lịch khám"),
            ),

            const SizedBox(height: 20),

            /// 📋 DANH SÁCH
            Expanded(
              child: appointments.isEmpty
                  ? const Center(child: Text("Chưa có lịch khám"))
                  : ListView.builder(
                      itemCount: appointments.length,
                      itemBuilder: (_, index) {
                        final a = appointments[index];

                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.local_hospital),
                            title: Text(a.doctor),
                            subtitle: Text("Ngày: ${a.date}"),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                /// ✏️ SỬA
                                IconButton(
                                  icon: const Icon(Icons.edit,
                                      color: Colors.blue),
                                  onPressed: () => showForm(index: index),
                                ),

                                /// 🗑️ XÓA
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                  onPressed: () => deleteAppointment(index),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
