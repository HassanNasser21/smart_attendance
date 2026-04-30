import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class HomeHeader extends StatelessWidget {
  final dynamic user;

  const HomeHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 26.r,
          backgroundColor: AppTheme.primaryColor,
          child:  Icon(Icons.person, color: Colors.white, size: 28.sp),
        ),
         SizedBox(width: 12.w),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                "Hello, ${user.fullName}! 👋",
                maxLines: 1,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
               SizedBox(height: 4.h),
              Text("Welcome back", style: TextStyle(color: AppTheme.grey)),
            ],
          ),
        ),
      ],
    );
  }
}
