import 'package:smart_attendance/features/taps/scan/data/models/scan_response.dart';

abstract class ScanState {}

class ScanInitial extends ScanState {}

class ScanLoading extends ScanState {}
class ScanSuccess extends ScanState {
  final ScanResponse response;

  ScanSuccess(this.response);
}

class ScanError extends ScanState {
  final String message;

  ScanError(this.message);
}