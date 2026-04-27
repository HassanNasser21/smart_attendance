import 'package:smart_attendance/features/taps/home/data/models/home_response.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeSuccess extends HomeState {
  final HomeResponse homeResponse;
  HomeSuccess(this.homeResponse);
}
class HomeError extends HomeState {}