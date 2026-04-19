import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/shared/widgets/custom_num_container.dart';
import 'package:smart_attendance/shared/widgets/custom_tap_container.dart';

class HomeTap extends StatelessWidget {
  final UserModel user;
  final Function(int) onNavigate;
   HomeTap({Key? key,required this.user, required this.onNavigate}):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(height: 10),
          AutoSizeText(
            "Hello, ${user.fullName}! 👋",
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
