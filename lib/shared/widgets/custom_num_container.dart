import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class CustomNumContainer extends StatelessWidget {
  final String num;
  final String description;
  final Color color;
   CustomNumContainer({required this.num, required this.description, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
                width: MediaQuery.of(context).size.width * 0.37,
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
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      num,
                      style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        color: color,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      description,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall!.copyWith(color: AppTheme.grey),
                    ),
                  ],
                ),
              );
  }
}