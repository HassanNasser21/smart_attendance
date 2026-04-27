import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_attendance/features/taps/history/data/repository/history_repository.dart';
import 'package:smart_attendance/features/taps/history/view_model/history_state.dart';

class HistoryViewModel extends Cubit<HistoryState>{
  final HistoryRepository historyRepository;
  HistoryViewModel(this.historyRepository) : super(HistoryInitial());
  Future<void> getHistory(String token) async {
    emit(HistoryLoading());
    try {
      final history = await historyRepository.getHistory(token);
      emit(HistorySuccess(history));
    } catch (e) {
      emit(HistoryError(e.toString()));
    }
  }
}