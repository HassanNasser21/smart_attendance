import 'package:dio/dio.dart';
import 'package:smart_attendance/core/constants/api_constants.dart';
import 'package:smart_attendance/features/taps/home/data/data_source/home_remote_data_source.dart';
import 'package:smart_attendance/features/taps/home/data/models/home_response.dart';

class HomeApiRemoteDataSource implements HomeRemoteDataSource{
  final Dio dio;
  HomeApiRemoteDataSource(this.dio);
  @override
  Future<HomeResponse> getHomeData(String token) async{
    try{
           final response = await dio.get(
        ApiConstants.summaryEndpoint,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return HomeResponse.fromJson(response.data);
    }catch(e){
      throw Exception("Failed to fetch home data");
    }
  }
}