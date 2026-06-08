class Patient {
  final int id;
  final String name;
  final String phone;
  final String address;
  final int patientCode; // Mã bệnh nhân (số thứ tự)

  Patient({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.patientCode,
  });

  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      address: map['address'],
      patientCode: map['patientCode'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'address': address,
      'patientCode': patientCode,
    };
  }
}
