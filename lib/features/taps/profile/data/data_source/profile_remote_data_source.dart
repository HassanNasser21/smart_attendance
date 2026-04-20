import 'package:smart_attendance/features/taps/profile/data/models/student_model.dart';

abstract class ProfileRemoteDataSource {
  Future<StudentModel> getProfile( String token);
}
