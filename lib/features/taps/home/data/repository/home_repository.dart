import 'package:smart_attendance/features/taps/home/data/data_source/home_remote_data_source.dart';
import 'package:smart_attendance/features/taps/home/data/models/home_response.dart';

class HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  HomeRepository(this.remoteDataSource);
  Future<HomeResponse> getHomeData(String token) async {
    try {
      return await remoteDataSource.getHomeData(token);
    } catch (e) {
      throw Exception("Failed to fetch home data");
    }
  }
}
