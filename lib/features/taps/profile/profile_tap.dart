import 'package:flutter/material.dart';
import 'package:smart_attendance/features/auth/view/login_screen.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/shared/widgets/custom_profile_data_container.dart';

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
            InkWell(
                onTap: () {
                  Navigator.pushReplacementNamed(context, LoginScreen.routeName);
                },
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xffFF5659), AppTheme.red],
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Icon(
                          Icons.logout_rounded,
                          color: AppTheme.white,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Log Out",
                          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            color: AppTheme.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
