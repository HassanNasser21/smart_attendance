class ScanResponse {
  final String? message;
  final String? lectureName;
  final String? markedAt;
  final bool success;
  ScanResponse({
    this.message,
    this.lectureName,
    this.markedAt,
    this.success = true,
  });
  factory ScanResponse.fromJson(Map<String, dynamic> json) {
    return ScanResponse(
      message: json['message'],
      lectureName: json['lectureName'],
      markedAt: json['markedAt'],
      success: true,
    );
  }

  factory ScanResponse.error(String errorMessage) {
    return ScanResponse(message: errorMessage, success: false);
  }
}
