import 'package:flutter/material.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class CustomAttendanceHistoryContainer extends StatelessWidget {
  final String courseName;
  final String date;
  final String status;
  CustomAttendanceHistoryContainer({
    super.key,
    required this.courseName,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightGrey.withAlpha(100),
            blurRadius: 10,
            spreadRadius: 2,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                courseName,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppTheme.black,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                date,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: AppTheme.grey),
              ),
            ],
          ),
          Spacer(),
          Container(
            alignment: Alignment.center,
            height: 50,
            width: 80,
            decoration: BoxDecoration(
              color: status == "Present" ? AppTheme.present : AppTheme.absent,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              status,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: status == "Present" ? AppTheme.green : AppTheme.red,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
