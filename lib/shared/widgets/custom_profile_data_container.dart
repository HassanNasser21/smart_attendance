import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class CustomProfileDataContainer extends StatelessWidget {
  final String label;
  final String value;
  final IconData iconName;
  const CustomProfileDataContainer({super.key, required this.label, required this.value, required this.iconName,});

  @override
  Widget build(BuildContext context) {
    return  Container(
            padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppTheme.primaryColor, width: 1.w),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(100),
                  blurRadius: 10.r,
                  spreadRadius: 2.r,
                  offset: Offset(0, 10.h),
                ),
              ],
            ),
            child: Row(
              
              children: [
                Icon(iconName, color: AppTheme.primaryColor,size: 30.sp,),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall!.copyWith(color: AppTheme.grey, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      value,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium!.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          );
  }
}