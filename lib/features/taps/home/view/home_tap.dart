/*
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/features/taps/home/graph_circle.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/shared/widgets/custom_num_container.dart';
import 'package:smart_attendance/shared/widgets/custom_tap_container.dart';

class HomeTap extends StatefulWidget {
  final UserModel user;
  final Function(int) onNavigate;
  HomeTap({Key? key, required this.user, required this.onNavigate})
    : super(key: key);

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(height: 10),
            AutoSizeText(
              "Hello, ${widget.user.fullName}! 👋",
              maxLines: 1,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                CustomNumContainer(
                  num: "25",
                  description: "Present",
                  color: AppTheme.green,
                ),

                SizedBox(width: 18),
                CustomNumContainer(
                  num: "7",
                  description: "Absent",
                  color: AppTheme.red,
                ),
              ],
            ),
            SizedBox(height: 10),

            GraphCircle(
              key: ValueKey(DateTime.now().millisecondsSinceEpoch),

              presentTotal: 25,
              absentTotal: 7,
            ),
            SizedBox(height: 10),
            InkWell(
              onTap: () => widget.onNavigate(2),
              child: CustomTapContainer(
                nameTap: "My Lectures",
                iconTap: Icons.menu_book_rounded,
              ),
            ),
            SizedBox(height: 15),
            InkWell(
              onTap: () => widget.onNavigate(1),
              child: CustomTapContainer(
                nameTap: "Scan Qr",
                iconTap: Icons.qr_code_scanner,
              ),
            ),
            SizedBox(height: 15),
            InkWell(
              onTap: () => widget.onNavigate(2),
              child: CustomTapContainer(
                nameTap: "Attendance History",
                iconTap: Icons.history,
              ),
            ),
            SizedBox(height: 15),
            InkWell(
              onTap: () => widget.onNavigate(3),
              child: CustomTapContainer(
                nameTap: "Profile",
                iconTap: Icons.person,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

*/

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            HomeHeader(user: widget.user),
            const SizedBox(height: 20),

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

            const SizedBox(height: 20),

            Quickactions(widget.onNavigate),

            const SizedBox(height: 20),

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
            const SizedBox(height: 20),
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
