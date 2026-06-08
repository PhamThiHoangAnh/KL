// lib/models/doctor_model.dart
class Doctor {
  final int id;
  final String degree;
  final String name;
  final String specialty;
  final String experience;
  final String description;
  final int price;
  final String imageUrl;
  final double rating;

  Doctor({
    required this.id,
    required this.degree,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.rating = 4.5,
  });

  String get fullName => "$degree $name";
}
