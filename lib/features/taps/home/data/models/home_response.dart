class HomeResponse {
  final int presentCount;
  final int absentCount;
  HomeResponse({required this.presentCount, required this.absentCount});

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    return HomeResponse(
      presentCount: json['presentCount'],
      absentCount: json['absentCount'],
    );
  }
}