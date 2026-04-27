/*
import 'package:flutter/material.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class HomeFooter extends StatelessWidget {
  const HomeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Text(
        "Keep going! Your attendance is excellent 🔥",
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class HomeFooter extends StatelessWidget {
  final double presentCount;
  final double absentCount;

  const HomeFooter({
    super.key,
    required this.presentCount,
    required this.absentCount,
  });

  @override
  Widget build(BuildContext context) {
    final total = presentCount + absentCount;

    final percentage = total == 0 ? 0 : (presentCount / total) * 100;

    String message;
    Color bgColor;

    if (percentage >= 90) {
      message = "Keep going! Your attendance is excellent 🔥";
      bgColor = AppTheme.green;
    } else if (percentage >= 75) {
      message = "Very good attendance 👏";
      bgColor = Colors.blue;
    } else if (percentage >= 60) {
      message = "Good, but you need more focus ⚠️";
      bgColor = Colors.orange;
    } else {
      message = "Warning! Low attendance 🚨";
      bgColor = AppTheme.red;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold, color: bgColor),
      ),
    );
  }
}
