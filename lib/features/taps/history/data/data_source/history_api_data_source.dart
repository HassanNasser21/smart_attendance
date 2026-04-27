import 'package:dio/dio.dart';
import 'package:smart_attendance/core/constants/api_constants.dart';
import 'package:smart_attendance/features/taps/history/data/data_source/history_data_source.dart';
import 'package:smart_attendance/features/taps/history/data/models/history_model.dart';

class HistoryApiDataSource implements HistoryDataSource {
  final Dio dio;

  HistoryApiDataSource(this.dio);
  @override
  Future<List<HistoryModel>> getHistory(String token) async {
    try {
      List<HistoryModel> historyList = [];
      final response = await dio.get(
        ApiConstants.historyEndpoint,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      historyList = (response.data as List)
          .map((item) => HistoryModel.fromJson(item))
          .toList();
      return historyList;
    } catch (e) {
      throw Exception("Failed to fetch history");
    }
  }
}
