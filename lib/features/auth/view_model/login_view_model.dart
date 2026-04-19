import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_attendance/features/auth/data/models/login_request.dart';
import 'package:smart_attendance/features/auth/data/repository/auth_repository.dart';
import 'package:smart_attendance/features/auth/view_model/login_state.dart';

class LoginViewModel extends Cubit<LoginState> {
  final AuthRepository _repository;
  LoginViewModel(this._repository) : super(LoginInitial());
  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final response = await _repository.login(
        LoginRequest(email: email, password: password),
      );
      if (response.user.role.toLowerCase() == 'student') {
        emit(LoginSuccess(response));
      } else {
        emit(LoginError('Only students can log in'));
      }
    } catch (exception) {
      emit(LoginError('failed to login, please try again later'));
    }
  }
}
