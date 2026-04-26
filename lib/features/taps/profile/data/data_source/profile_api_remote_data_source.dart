import 'package:dio/dio.dart';
import 'package:smart_attendance/core/constants/api_constants.dart';
import 'package:smart_attendance/features/taps/profile/data/data_source/profile_remote_data_source.dart';
import 'package:smart_attendance/features/taps/profile/data/models/student_model.dart';

class ProfileApiRemoteDataSource implements ProfileRemoteDataSource {
  final Dio dio;
  ProfileApiRemoteDataSource(this.dio);

  @override
  Future<StudentModel> getProfile(String token) async {
   
    try {
      final response = await dio.get(
        ApiConstants.fcaiGetProfileEndpoint,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      
      return StudentModel.fromJson(response.data);
    } catch (e) {
     
      String? message;
      throw Exception(message ?? 'failed to get profile');
    }
  }
}
