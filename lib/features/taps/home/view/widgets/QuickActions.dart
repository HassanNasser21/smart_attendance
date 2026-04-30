import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class Quickactions extends StatelessWidget {
  final Function(int) onNavigate;
  const Quickactions(  this.onNavigate);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Quick Actions",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
        ),
         SizedBox(height: 12.h),

        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                title: "Scan QR",
                icon: Icons.qr_code_scanner,
                color: AppTheme.primaryColor,
                onTap: () => onNavigate(1),
              ),
            ),
             SizedBox(width: 12.w),
            Expanded(
              child: _buildActionButton(
                title: "History",
                icon: Icons.history,
                color: AppTheme.green,
                onTap: () => onNavigate(2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _buildActionButton({
  required String title,
  required IconData icon,
  required Color color,
  required VoidCallback onTap,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(20.r),
    onTap: onTap,
    child: Container(
      height: 95.h,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30.sp),
           SizedBox(height: 8.h),
          Text(
            title,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
  );
}
