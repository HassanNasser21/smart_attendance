import 'package:smart_attendance/features/taps/profile/data/data_source/profile_remote_data_source.dart';
import 'package:smart_attendance/features/taps/profile/data/models/student_model.dart';

class ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  const ProfileRepository( this.remoteDataSource);

  Future<StudentModel> getProfile(String token)async {
    try{
      final response = await remoteDataSource.getProfile(token);
      return response;

    }catch(e){
      throw Exception('failed to get profile $e');
    }

  } 
}
