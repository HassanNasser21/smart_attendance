import 'package:smart_attendance/features/taps/history/data/models/history_model.dart';

abstract class HistoryDataSource {
  Future<List<HistoryModel>> getHistory(String token);
  
}