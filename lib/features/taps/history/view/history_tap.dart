import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
import 'package:smart_attendance/core/widgets/error_indicator.dart';
import 'package:smart_attendance/core/widgets/loading_indecator.dart';
import 'package:smart_attendance/features/taps/history/view_model/history_state.dart';
import 'package:smart_attendance/features/taps/history/view_model/history_view_model.dart';
import 'package:smart_attendance/shared/widgets/custom_attendance_history_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HistoryTap extends StatefulWidget {
  const HistoryTap({super.key});

  @override
  State<HistoryTap> createState() => _HistoryTapState();
}

class _HistoryTapState extends State<HistoryTap> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    final storage = const FlutterSecureStorage();
    final token = await storage.read(key: 'token');
    if (token != null) {
      context.read<HistoryViewModel>().getHistory(token);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryViewModel, HistoryState>(
      builder: (context, state) {
        if (state is HistoryLoading) {
          return LoadingIndicator();
        } else if (state is HistorySuccess) {
          if (state.history.isEmpty) {
            return const Center(child: Text("No history"));
          }
          return ListView.separated(
            padding:  EdgeInsets.all(16.0.w),
            itemCount: state.history.length,
            separatorBuilder: (context, index) {
              return  SizedBox(height: 8.0.h);
            },
            itemBuilder: (context, index) {
              final history = state.history[index];
              return CustomAttendanceHistoryContainer(
                courseName: history.courseName,
                date: DateFormate(history.lectureDate),
                status: history.status,
              );
            },
          );
        } else if (state is HistoryError) {
          return ErrorIndicator();
        }
        return const Center(child: Text("Unexpected state"));
      },
    );
  }
}

String DateFormate(String date) {
  DateTime lectureDate = DateTime.parse(date);

  String formattedDate = DateFormat("MMM d, yyyy").format(lectureDate);

  int weekNumber = ((lectureDate.day - 1) ~/ 7) + 1;
  String finalText = "Week $weekNumber - $formattedDate";
  return finalText;
}
