

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smart_attendance/core/widgets/loading_indecator.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/features/taps/history/view_model/history_state.dart';
import 'package:smart_attendance/features/taps/history/view_model/history_view_model.dart';
import 'package:smart_attendance/features/taps/home/view/widgets/QuickActions.dart';
import 'package:smart_attendance/features/taps/home/view/widgets/attendance_Card.dart';
import 'package:smart_attendance/features/taps/home/view/widgets/home_footer.dart';
import 'package:smart_attendance/features/taps/home/view/widgets/home_header.dart';
import 'package:smart_attendance/features/taps/home/view/widgets/recent_activity.dart';
import 'package:smart_attendance/features/taps/home/view_model/home_state.dart';
import 'package:smart_attendance/features/taps/home/view_model/home_view_model.dart';

class HomeTap extends StatefulWidget {
  final UserModel user;
  final Function(int) onNavigate;

  const HomeTap({super.key, required this.user, required this.onNavigate});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchHomeData();
    _fetchHistory();
  }

  Future<void> _fetchHomeData() async {
    final storage = const FlutterSecureStorage();
    final token = await storage.read(key: 'token');
    if (token != null) {
      context.read<HomeViewModel>().getHomeData(token);
    }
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
    return SafeArea(
      child: SingleChildScrollView(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          children: [
            HomeHeader(user: widget.user),
             SizedBox(height: 20.h),

            BlocBuilder<HomeViewModel, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const LoadingIndicator();
                }
                if (state is HomeSuccess) {
                  return AttendanceCard(
                    presentCount: state.homeResponse.presentCount.toDouble(),
                    absentCount: state.homeResponse.absentCount.toDouble(),
                  );
                }
                if (state is HomeError) {
                  return const Text("Error fetching Attendance data");
                }
                return const Text("Unexpected state");
              },
            ),

             SizedBox(height: 20.h),

            Quickactions(widget.onNavigate),

             SizedBox(height: 20.h),

            BlocBuilder<HistoryViewModel, HistoryState>(
              builder: (context, state) {
                if (state is HistoryLoading) {
                  return const LoadingIndicator();
                }

                if (state is HistorySuccess) {
                  if (state.history.isNotEmpty) {
                    final recent = state.history.take(2).toList();

                    return RecentActivity(activities: recent);
                  } else if (state.history.length == 1) {
                    return RecentActivity(activities: state.history);
                  } else {
                    return const Text("No recent activity");
                  }
                }

                return const SizedBox();
              },
            ),
             SizedBox(height: 20.h),
            BlocBuilder<HomeViewModel, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const LoadingIndicator();
                }
                if (state is HomeSuccess) {
                  return HomeFooter(
                    presentCount: state.homeResponse.presentCount.toDouble(),
                    absentCount: state.homeResponse.absentCount.toDouble(),
                  );
                }
                if (state is HomeError) {
                  return const Text("Error fetching Attendance data");
                }
                return const Text("Unexpected state");
              },
            ),
          ],
        ),
      ),
    );
  }
}
