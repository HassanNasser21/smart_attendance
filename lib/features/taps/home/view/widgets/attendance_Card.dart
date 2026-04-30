import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/features/taps/home/view/widgets/graph_circle.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/shared/widgets/custom_num_container.dart';

class AttendanceCard extends StatefulWidget {
  final double presentCount;
  final double absentCount;
  const AttendanceCard({
    super.key,
    required this.presentCount,
    required this.absentCount,
  });

  @override
  State<AttendanceCard> createState() => _AttendanceCardState();
}

class _AttendanceCardState extends State<AttendanceCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:  EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            blurRadius: 12.r,
            color: Colors.black.withValues(alpha: 0.06),
            offset:  Offset(0, 6.h),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Attendance Overview",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
           SizedBox(height: 16.h),

          GraphCircle(
            presentTotal: widget.presentCount,
            absentTotal: widget.absentCount,
          ),

           SizedBox(height: 16.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              CustomNumContainer(
                num: "${widget.presentCount.toInt()}",
                description: "Present",
                color: AppTheme.green,
              ),

              SizedBox(width:16.w),
              CustomNumContainer(
                num: "${widget.absentCount.toInt()}",
                description: "Absent",
                color: AppTheme.red,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
