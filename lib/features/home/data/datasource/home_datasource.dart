import 'package:medigo/core/constant/app_image.dart';
import 'package:medigo/core/network/api_client.dart';
import 'package:medigo/features/home/data/models/doctor_model.dart';
import 'package:medigo/features/home/data/models/specialty_model.dart';

class HomeDataSource {
  final ApiClient apiClient;

  HomeDataSource({required this.apiClient});

  static const List<SpecialtyModel> specialties = [
    SpecialtyModel(title: "Dentist", image: AppImage.imagesSpecialityDentist),
    SpecialtyModel(
      title: "Ophthalmologist",
      image: AppImage.imagesSpecialityOphthalmologist,
    ),
    SpecialtyModel(
      title: "ENT Specialist",
      image: AppImage.imagesSpecialityEntSpecialist,
    ),
    SpecialtyModel(
      title: "Otologist",
      image: AppImage.imagesSpecialityOtologist,
    ),
    SpecialtyModel(
      title: "Cardiologist",
      image: AppImage.imagesSpecialityCardiologist,
    ),
  ];

  Future<List<DoctorModel>> getDoctors({
    String? name,
    String? specialty,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    int? availability,
    int? consultationType,
    int? experience,
    int? gender,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (name != null && name.isNotEmpty) queryParams['name'] = name;
      if (specialty != null && specialty.isNotEmpty) queryParams['specialty'] = specialty;
      if (minPrice != null) queryParams['min_price'] = minPrice;
      if (maxPrice != null) queryParams['max_price'] = maxPrice;
      if (minRating != null) queryParams['min_rating'] = minRating;
      if (availability != null) queryParams['availability'] = availability;
      if (consultationType != null) queryParams['consultation_type'] = consultationType;
      if (experience != null) queryParams['experience'] = experience;
      if (gender != null) queryParams['gender'] = gender;

      final response = await apiClient.dio.get('/doctors', queryParameters: queryParams);
      final data = response.data as List;

      return data.map((json) => DoctorModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch doctors: $e');
    }
  }

  Future<bool> toggleFavorite(int doctorId) async {
    try {
      final response = await apiClient.dio.post(
        '/favorites',
        data: {'doctor_id': doctorId},
      );
      if (response.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error toggling favorite: $e');
      return false;
    }
  }
}

