
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class GraphCircle extends StatelessWidget {
  final double presentTotal;
  final double absentTotal;

  const GraphCircle({
    super.key,
    required this.presentTotal,
    required this.absentTotal,
  });

  @override
  Widget build(BuildContext context) {
    final total = presentTotal + absentTotal;

    final presentPercent = total == 0 ? 0 : (presentTotal / total * 100);

    return Container(
      height: 240.h,
      width: 240.w,
      padding:  EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            blurRadius: 18.r,
            spreadRadius: 2.r,
            offset:  Offset(0, 8.h),
            color: Colors.black.withValues(alpha: .08),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 4.w,
              centerSpaceRadius: 72.r,
              startDegreeOffset: -90,
              sections: [
                PieChartSectionData(
                  value: presentTotal,
                  color: AppTheme.green,
                  radius: 22.r,
                  showTitle: false,
                  borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: .8),
                    width: 2.w,
                  ),
                ),
                PieChartSectionData(
                  value: absentTotal,
                  color: AppTheme.red,
                  radius: 18.r,
                  showTitle: false,
                ),
              ],
            ),
            duration: const Duration(milliseconds: 1800),
            curve: Curves.easeOutCubic,
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${presentPercent.toStringAsFixed(0)}%",
                style:  TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 4.h),
              Text(
                "Attendance",
                style: TextStyle(fontSize: 13.sp, color: AppTheme.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
