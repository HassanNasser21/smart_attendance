import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      padding:  EdgeInsets.all(16.w),
      height: 100.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightGrey.withAlpha(100),
            blurRadius: 10.r,
            spreadRadius: 2.r,
            offset: Offset(0, 10.h),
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
            height: 50.h,
            width: 80.w,
            decoration: BoxDecoration(
              color: status == "Present" ? AppTheme.present : AppTheme.absent,
              borderRadius: BorderRadius.circular(30.r),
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
