class ScanResponse {
  final String? message;
  final String? lectureName;
  final String? markedAt;
  ScanResponse({this.message, this.lectureName, this.markedAt});
  factory ScanResponse.fromJson(Map<String, dynamic> json) {
    return ScanResponse(
      message: json['message'],
      lectureName: json['lectureName'],
      markedAt: json['markedAt'],
    );
  }
}