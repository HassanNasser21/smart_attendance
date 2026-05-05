class StudentModel {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String nationalId;
  final int level;
  final String? departmentName;
  final String? profilePictureUrl;

  StudentModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.nationalId,
    required this.level,
    required this.departmentName,
    this.profilePictureUrl,
  });
  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      nationalId: json['nationalId'] ?? '',
      level: json['level'] ?? '',
      departmentName: json['departmentName'],
      profilePictureUrl: json['profilePictureUrl'],
    );
  }
}
