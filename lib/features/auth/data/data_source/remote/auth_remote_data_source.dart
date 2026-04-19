import 'package:smart_attendance/features/auth/data/models/login_request.dart';
import 'package:smart_attendance/features/auth/data/models/login_response.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login(LoginRequest request);
}