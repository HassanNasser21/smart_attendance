import 'package:dio/dio.dart';
import 'package:smart_attendance/core/constants/api_constants.dart';
import 'package:smart_attendance/features/auth/data/data_source/remote/auth_remote_data_source.dart';
import 'package:smart_attendance/features/auth/data/models/login_request.dart';
import 'package:smart_attendance/features/auth/data/models/login_response.dart';

class AuthApiRemoteDataSource implements AuthRemoteDataSource {
  final Dio dio;
  AuthApiRemoteDataSource(this.dio);
  @override
  Future<LoginResponse> login(LoginRequest request) async {
   
     try{
       final response = await dio.post(
        ApiConstants.fcaiLoginEndpoint,
        data: request.toJson(),
      );
      return LoginResponse.fromJson(response.data);
      }
      catch(exception){
        String? message;
        throw Exception(message??'failed to login');
      }
    

  }

}