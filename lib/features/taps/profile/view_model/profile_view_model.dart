import 'package:smart_attendance/features/taps/profile/view_model/profile_state.dart';
import 'package:smart_attendance/features/taps/profile/data/repository/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileViewModel extends Cubit<ProfileState> {
  final ProfileRepository profileRepository;
  ProfileViewModel(this.profileRepository) : super(ProfileInitial());

  Future<void> getProfile(String token) async {
    emit(ProfileLoading());
    try {
      final profile = await profileRepository.getProfile(token);
      emit(ProfileSuccess(profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}