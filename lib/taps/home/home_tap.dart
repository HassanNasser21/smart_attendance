import 'package:flutter/material.dart';
import 'package:smart_attendance/app_theme.dart';
import 'package:smart_attendance/widgets/custom_num_container.dart';
import 'package:smart_attendance/widgets/custom_tap_container.dart';

class HomeTap extends StatelessWidget {
  final Function(int) onNavigate;
   HomeTap({Key? key,required this.onNavigate}):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(height: 10),
          Text(
            "Hello, Ahmed! 👋",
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

              SizedBox(width: 20),
              CustomNumContainer(
                num: "7",
                description: "Absent",
                color: AppTheme.red,
              ),
            ],
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: () => onNavigate(2),
            child: CustomTapContainer(
              nameTap: "My Lectures",
              iconTap: Icons.menu_book_rounded,
            ),
          ),
          SizedBox(height: 15),
          InkWell(
            onTap: () => onNavigate(1),
            child: CustomTapContainer(
              nameTap: "Scan Qr",
              iconTap: Icons.qr_code_scanner,
            ),
          ),
          SizedBox(height: 15),
          InkWell(
            onTap: () => onNavigate(2),
            child: CustomTapContainer(
              nameTap: "Attendance History",
              iconTap: Icons.history,
            ),
          ),
          SizedBox(height: 15),
          InkWell(
            onTap: () => onNavigate(3),
            child: CustomTapContainer(
              nameTap: "Profile",
              iconTap: Icons.person,
            ),
          ),
        ],
      ),
    );
  }
}
