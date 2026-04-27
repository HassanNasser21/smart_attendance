import 'package:flutter/material.dart';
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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            color: Colors.black.withValues(alpha: 0.06),
            offset: const Offset(0, 6),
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
          const SizedBox(height: 16),

          GraphCircle(
            presentTotal: widget.presentCount,
            absentTotal: widget.absentCount,
          ),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              CustomNumContainer(
                num: "${widget.presentCount.toInt()}",
                description: "Present",
                color: AppTheme.green,
              ),

              SizedBox(width:16),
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
