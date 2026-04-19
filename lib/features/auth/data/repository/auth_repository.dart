import 'package:smart_attendance/features/auth/data/data_source/remote/auth_api_remote_data_source.dart';
import 'package:smart_attendance/features/auth/data/data_source/remote/auth_remote_data_source.dart';
import 'package:smart_attendance/features/auth/data/models/login_request.dart';
import 'package:smart_attendance/features/auth/data/models/login_response.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource ;
  AuthRepository(this._remoteDataSource);
  Future<LoginResponse> login(LoginRequest request) async {
    try{
      final response = await _remoteDataSource.login(request);
      return response;
    }
    catch(exception){
     
      throw Exception('failed to login $exception');
    }
  }
}