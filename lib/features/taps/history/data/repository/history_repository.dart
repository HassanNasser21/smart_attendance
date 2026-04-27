import 'package:smart_attendance/features/taps/history/data/data_source/history_data_source.dart';
import 'package:smart_attendance/features/taps/history/data/models/history_model.dart';

class HistoryRepository {
  final HistoryDataSource dataSource;
  HistoryRepository(this.dataSource);
  Future<List<HistoryModel>> getHistory(String token) async {
    try {
      return await dataSource.getHistory(token);
    } catch (e) {
      throw Exception("Failed to fetch history");
    }
  }
}
