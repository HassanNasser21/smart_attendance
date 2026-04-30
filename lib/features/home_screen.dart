import 'package:flutter/material.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/features/taps/history/view/history_tap.dart';
import 'package:smart_attendance/features/taps/home/view/home_tap.dart';
import 'package:smart_attendance/features/taps/profile/view/profile_tap.dart';
import 'package:smart_attendance/features/taps/scan/view/scan_tap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  final UserModel user;
  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final List<String> titles = [
    'Home',
    'Scan QR',
    'Attendance History',
    'Profile',
  ];
  late final List<Widget> taps;
  @override
  void initState() {
    super.initState();
    taps = [
      HomeTap(
        user: widget.user,
        onNavigate: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
      const ScanTap(),
      const HistoryTap(),
      const ProfileTap(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[currentIndex],
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: AppTheme.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppTheme.primaryColor,
        centerTitle: true,
      ),

      body: taps[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppTheme.grey.withAlpha(150), width: 0.5.w),
          ),
        ),
        child: BottomNavigationBar(
          elevation: 0,

          currentIndex: currentIndex,
          onTap: (index) {
            if (currentIndex == index) return;
            currentIndex = index;
            setState(() {});
          },
          selectedIconTheme: IconThemeData(size: 35.sp),
          unselectedIconTheme: IconThemeData(size: 28.sp),
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.black,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.qr_code_scanner),
              label: 'Scan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'History',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
