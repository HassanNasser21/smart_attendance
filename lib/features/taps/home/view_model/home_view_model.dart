import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_attendance/features/taps/home/data/repository/home_repository.dart';
import 'package:smart_attendance/features/taps/home/view_model/home_state.dart';

class HomeViewModel extends Cubit<HomeState> {
  final HomeRepository homeRepository;
  HomeViewModel(this.homeRepository) : super(HomeInitial());
  Future<void> getHomeData(String token) async {
    emit(HomeLoading());
    try {
      final homeResponse = await homeRepository.getHomeData(token);
      emit(HomeSuccess(homeResponse));
    } catch (e) {
      emit(HomeError());
    }
  }
}
