import 'package:smart_attendance/features/taps/scan/data/data_source/scan_api_remote_data_source.dart';
import 'package:smart_attendance/features/taps/scan/data/data_source/scan_remote_data_source.dart';
import 'package:smart_attendance/features/taps/scan/data/models/scan_request.dart';
import 'package:smart_attendance/features/taps/scan/data/models/scan_response.dart';

class ScanRepository {
  final ScanRemoteDataSource _remoteDataSource;
  const ScanRepository(this._remoteDataSource);

  Future<ScanResponse> scan(ScanRequest request) {
    try {
      return _remoteDataSource.scan(request);
    } catch (e) {
      throw Exception('Failed to scan QR code: $e');
    }
  }
}
