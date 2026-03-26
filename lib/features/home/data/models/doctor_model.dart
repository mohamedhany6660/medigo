class DoctorModel {
  final int id;
  final String name;
  final String specialty;
  final String image;
  final double rating;
  final int reviews;
  final double price;
  final bool isAvailable;
  bool isFavorite;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.price,
    this.isAvailable = true,
    this.isFavorite = false,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      specialty: json['specialty'] ?? '',
      image: json['image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviews: json['reviews'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      isAvailable: true,
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}

