import 'package:dio/dio.dart';
import 'package:smart_attendance/core/constants/api_constants.dart';
import 'package:smart_attendance/features/taps/scan/data/data_source/scan_remote_data_source.dart';
import 'package:smart_attendance/features/taps/scan/data/models/scan_request.dart';
import 'package:smart_attendance/features/taps/scan/data/models/scan_response.dart';

class ScanApiRemoteDataSource implements ScanRemoteDataSource {
  final Dio dio;
  ScanApiRemoteDataSource(this.dio);

  @override
  Future<ScanResponse> scan(ScanRequest request) async {
    try {
      print("the student token : ${request.studentToken}");
      print("the qr code token : ${request.qrCodeToken}");
      final response = await dio.post(
        ApiConstants.scanEndpoint,
        data: request.toJson(),
        options: Options(
          headers: {'Authorization': 'Bearer ${request.studentToken}'},
        ),
      );
      print("the response data : ${response.data}");
      return ScanResponse.fromJson(response.data);
    } catch (e) {
      if (e is DioException && e.response != null) {
        print(
          "the error response data .................. : ${e.response!.data}",
        );
        // throw Exception(e.response!.data['message'] ?? 'Failed to scan QR code');
      }
      throw Exception('Failed to scan QR code: $e');
    }
  }
}
