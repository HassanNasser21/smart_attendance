import 'package:smart_attendance/features/taps/home/data/models/home_response.dart';

abstract class HomeRemoteDataSource {
  Future<HomeResponse> getHomeData(String token);
}