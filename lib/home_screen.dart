import 'package:flutter/material.dart';
import 'package:smart_attendance/app_theme.dart';
import 'package:smart_attendance/taps/history/history_tap.dart';
import 'package:smart_attendance/taps/home/home_tap.dart';
import 'package:smart_attendance/taps/profile/profile_tap.dart';
import 'package:smart_attendance/taps/scan/scan_tap.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<String> titles = ['Home', 'Scan QR', 'Attendance History', 'Profile'];
  List<Widget> taps = [
    const HomeTap(),
    const ScanTap(),
    const HistoryTap(),
    const ProfileTap(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${titles[currentIndex]}"),
        backgroundColor: AppTheme.primaryColor,
        centerTitle: true,
      ),
      body: taps[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.grey.withAlpha(150), width: 0.5)),
        ),
        child: BottomNavigationBar(
          elevation: 0,

          currentIndex: currentIndex,
          onTap: (index) {
            if (currentIndex == index) return;
            currentIndex = index;
            setState(() {});
          },
          selectedIconTheme: IconThemeData(size: 35),
          unselectedIconTheme: IconThemeData(size: 28),
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.black,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Scan'),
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
