class ScanRequest {
  final String? studentToken;
  final String? qrCodeToken;

  ScanRequest({this.studentToken, this.qrCodeToken});

  Map<String, dynamic> toJson() {
    return {
      
      'qrPayLoad': qrCodeToken,
    };
  }
}
