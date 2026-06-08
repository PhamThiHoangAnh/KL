class ClinicModel {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final String type; // 'hospital' hoặc 'clinic'
  final List<String> services;

  ClinicModel({
    required this.id,
    required this.name,
    required this.address,
    required this.imageUrl,
    required this.type,
    required this.services,
  });

  factory ClinicModel.fromFirestore(Map<String, dynamic> data, String id) {
    return ClinicModel(
      id: id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      type: data['type'] ?? 'clinic',
      services: List<String>.from(data['services'] ?? []),
    );
  }
}
