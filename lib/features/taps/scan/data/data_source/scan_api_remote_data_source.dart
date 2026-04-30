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
      final response = await dio.post(
        ApiConstants.scanEndpoint,
        data: request.toJson(),
        options: Options(
          headers: {'Authorization': 'Bearer ${request.studentToken}'},
        ),
      );

      return ScanResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final errorData = e.response?.data;
        if (errorData["errors"] != null) {
          final errors = errorData["errors"] as Map<String, dynamic>;
          final firstKey = errors.keys.first;
          final firstMessage = (errors[firstKey] as List).first;
          return  ScanResponse(message: firstMessage);
        }
      }
      throw Exception("Failed to scan QR code: ${e.message}");
    }
  }
}
