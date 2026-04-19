import 'package:flutter/material.dart';
import 'package:smart_attendance/shared/widgets/custom_attendance_history_container.dart';

class HistoryTap extends StatelessWidget {
  const HistoryTap({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomAttendanceHistoryContainer(
              courseName: "Database Systems",
              date: "Week 3 — Mar 15, 2025",
              status: "Present",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Database Systems",
              date: "Week 2 — Mar 15, 2025",
              status: "Absent",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Operating Systems",
              date: "Week 2 — Mar 8, 2025",
              status: "Present",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Data Structures",
              date: "Week 2 — Mar 20, 2025",
              status: "Absent",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Database Systems",
              date: "Week 3 — Mar 15, 2025",
              status: "Present",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Database Systems",
              date: "Week 2 — Mar 15, 2025",
              status: "Absent",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Operating Systems",
              date: "Week 2 — Mar 8, 2025",
              status: "Present",
            ),
            SizedBox(height: 16),
            CustomAttendanceHistoryContainer(
              courseName: "Data Structures",
              date: "Week 2 — Mar 20, 2025",
              status: "Absent",
            ),
          ],
        ),
      ),
    );
  }
}
