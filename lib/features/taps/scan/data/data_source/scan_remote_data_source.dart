import 'package:smart_attendance/features/taps/scan/data/models/scan_request.dart';
import 'package:smart_attendance/features/taps/scan/data/models/scan_response.dart';

abstract class ScanRemoteDataSource {
  Future<ScanResponse> scan(ScanRequest request);
}