import 'package:flutter/material.dart';
import 'package:smart_attendance/widgets/custom_profile_data_container.dart';

class ProfileTap extends StatelessWidget {
  const ProfileTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
            SizedBox(height: 20),
            CustomProfileDataContainer(
              label: "Name",
              value: "Hassan Nasser",
              iconName: Icons.person,
            ),
            SizedBox(height: 15),
            CustomProfileDataContainer(
              label: "Email",
              value: "nasserhassan2001",
              iconName: Icons.email,
            ),
            SizedBox(height: 15),
            CustomProfileDataContainer(
              label: "National ID",
              value: "123456789",
              iconName: Icons.badge,
            ),
            SizedBox(height: 15),
            CustomProfileDataContainer(
              label: "Phone Number",
              value: "0123456789",
              iconName: Icons.phone,
            ),
            SizedBox(height: 15),
            CustomProfileDataContainer(
              label: "Department",
              value: "Computer Science",
              iconName: Icons.account_balance_rounded,
            ),
            SizedBox(height: 15),

            CustomProfileDataContainer(
              label: "Academic Year",
              value: "Forth Year",
              iconName: Icons.school,
            ),
            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
