class ServiceModel {
  final String id;
  final String title;
  final String iconPath; // Đường dẫn icon hoặc tên FontAwesome
  final String description;
  final double price;

  ServiceModel({
    required this.id,
    required this.title,
    required this.iconPath,
    required this.description,
    required this.price,
  });

  factory ServiceModel.fromMap(Map<String, dynamic> data, String id) {
    return ServiceModel(
      id: id,
      title: data['title'] ?? '',
      iconPath: data['iconPath'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
    );
  }
}
