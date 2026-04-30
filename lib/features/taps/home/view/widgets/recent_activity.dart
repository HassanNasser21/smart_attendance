import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class RecentActivity extends StatelessWidget {
  final List activities ;
   RecentActivity({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    return _buildCardSection(
      title: "Recent Activity",
      icon: Icons.check_circle,
      color: AppTheme.green,
      child:  Column(
        children: activities.map((item) {
          return Padding(
            padding:  EdgeInsets.only(bottom: 10.h),
            child: _ActivityRow(
              text:
                  "${item.status == "Present" ? "Present" : "Absent"} in ${item.courseName} ",
              icon: item.status == "Present"
                  ? Icons.check_circle
                  : Icons.cancel,
              color: item.status == "Present"
                  ? AppTheme.green
                  : AppTheme.red,
            ),
          );
        }).toList(),
      ),
    );
  }
}

Widget _buildCardSection({
  required String title,
  required IconData icon,
  required Color color,
  required Widget child,
}) {
  return Container(
    width: double.infinity,
    padding:  EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22.r),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          blurRadius: 10.r,
          color: AppTheme.black.withValues(alpha: 0.5),
          offset:  Offset(0, 5.h),
        ),
      ],
    ),
    child: Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color),
             SizedBox(width: 8.w),
            Text(
              title,
              style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 17.sp),
            ),
          ],
        ),
         SizedBox(height: 14.h),
        child,
      ],
    ),
  );
}

class _ActivityRow extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;

  const _ActivityRow({required this.text, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: color),
         SizedBox(width: 8.w),
        Expanded(child: Text(text)),
      ],
    );
  }
}
