import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class CustomTapContainer extends StatelessWidget {
  final String nameTap;
  final IconData iconTap;
   CustomTapContainer({required this.nameTap, required this.iconTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      width: double.infinity,
      height: 100.h,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightGrey.withAlpha(100),
            blurRadius: 10.r,
            spreadRadius: 2.r,
            offset: Offset(0, 10.h),
          ),
        ],
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: AppTheme.move,
                borderRadius: BorderRadius.all(Radius.circular(20.r)),
              ),
              child: Icon(
                iconTap,
                color: AppTheme.black,
                size: 30.sp,
              ),
            ),
            Text(
              nameTap,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: AppTheme.black,
                fontWeight: FontWeight.w500,
              ),
            ),

            Icon(Icons.arrow_forward_ios_rounded, color: AppTheme.grey),
          ],
        ),
      ),
    );
  }
}
