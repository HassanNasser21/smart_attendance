import 'package:smart_attendance/features/taps/profile/data/models/student_model.dart';

abstract  class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final StudentModel studentModel;
  ProfileSuccess(this.studentModel);
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}
