class HistoryModel {
    final String courseName;
    final String lectureName;
    final String lectureDate;
    final String status;
  
    HistoryModel({
      required this.courseName,
      required this.lectureName,
      required this.lectureDate,
      required this.status,
    });

    factory HistoryModel.fromJson(Map<String, dynamic> json) {
      return HistoryModel(
        courseName: json['courseName'],
        lectureName: json['lectureName'],
        lectureDate: json['lectureDate'],
        status: json['status'],
      );
    }
}