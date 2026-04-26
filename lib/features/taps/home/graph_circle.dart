
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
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
    return SizedBox(
      height: 200,
      width: 200,
      child: PieChart(
        duration: Duration(milliseconds: 1500),
        curve: Curves.easeInOut,

        PieChartData(
          sections: [
            PieChartSectionData(
              value: presentTotal,
              color: AppTheme.green,
              title: total == 0
                  ? "0%"
                  : "${(presentTotal / total * 100).toStringAsFixed(1)}%",
              radius: 70,
              titleStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            PieChartSectionData(
              value: absentTotal,
              color: AppTheme.red,
              title: total == 0
                  ? "0%"
                  : "${(absentTotal / total * 100).toStringAsFixed(1)}%",
              radius: 70,
              titleStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
          sectionsSpace: 0,
          centerSpaceRadius: 20,
        ),
      ),
    );
  }
}


/*
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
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
      height: 240,
      width: 240,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            blurRadius: 18,
            spreadRadius: 2,
            offset: const Offset(0, 8),
            color: Colors.black.withValues(alpha: .08),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 4,
              centerSpaceRadius: 72,
              startDegreeOffset: -90,
              sections: [
                PieChartSectionData(
                  value: presentTotal,
                  color: AppTheme.green,
                  radius: 22,
                  showTitle: false,
                  borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: .8),
                    width: 2,
                  ),
                ),
                PieChartSectionData(
                  value: absentTotal,
                  color: AppTheme.red,
                  radius: 18,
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
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Attendance",
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
*/