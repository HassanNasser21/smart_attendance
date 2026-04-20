class StudentModel {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String nationalId;
  final int level;
  final String departmentName;

  StudentModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.nationalId,
    required this.level,
    required this.departmentName,
  });
  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      nationalId: json['nationalId'] ?? '',
      level: json['level'] ?? '',
      departmentName: json['departmentName'] ?? '',
    );
  }
}
