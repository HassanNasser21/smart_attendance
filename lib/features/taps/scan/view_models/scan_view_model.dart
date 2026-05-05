import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_attendance/features/taps/scan/data/models/scan_request.dart';
import 'package:smart_attendance/features/taps/scan/data/repository/scan_repository.dart';
import 'package:smart_attendance/features/taps/scan/view_models/scan_state.dart';

class ScanViewModel extends Cubit<ScanState> {
  final ScanRepository scanRepository;
  ScanViewModel(this.scanRepository) : super(ScanInitial());

  Future<void> scan(String studentToken, String qrCodeToken) async {
    emit(ScanLoading());
    try {
      final response = await scanRepository.scan(
        ScanRequest(studentToken: studentToken, qrCodeToken: qrCodeToken),
      );
      if (response.success) {
        emit(ScanSuccess(response));
      } else {
        emit(ScanError(response.message ?? "Unknown error"));
      }
    } catch (e) {
      emit(ScanError(e.toString()));
    }
  }
}
