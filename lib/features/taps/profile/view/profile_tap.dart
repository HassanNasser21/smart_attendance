import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smart_attendance/core/widgets/error_indicator.dart';
import 'package:smart_attendance/features/auth/view/login_screen.dart';
import 'package:smart_attendance/features/taps/profile/data/data_source/profile_api_remote_data_source.dart';
import 'package:smart_attendance/features/taps/profile/data/data_source/profile_remote_data_source.dart';
import 'package:smart_attendance/features/taps/profile/data/repository/profile_repository.dart';
import 'package:smart_attendance/features/taps/profile/view_model/profile_state.dart';
import 'package:smart_attendance/features/taps/profile/view_model/profile_view_model.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/shared/widgets/custom_profile_data_container.dart';
import 'package:smart_attendance/core/widgets/loading_indecator.dart';

class ProfileTap extends StatefulWidget {
  const ProfileTap({super.key});

  @override
  State<ProfileTap> createState() => _ProfileTapState();
}

class _ProfileTapState extends State<ProfileTap> {
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
      _fetchProfile();
   
  }

  Future<void> _fetchProfile() async {
    final storage = const FlutterSecureStorage();
    final token = await storage.read(key: 'token');
    if (token != null) {
      context.read<ProfileViewModel>().getProfile(token);
    }
  }

  

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileViewModel, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const LoadingIndicator();
        } else if (state is ProfileError) {
          return const ErrorIndicator();
        } else if (state is ProfileSuccess) {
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
                    value: state.studentModel.fullName,
                    iconName: Icons.person,
                  ),
                  SizedBox(height: 15),
                  CustomProfileDataContainer(
                    label: "Email",
                    value: state.studentModel.email,
                    iconName: Icons.email,
                  ),
                  SizedBox(height: 15),
                  CustomProfileDataContainer(
                    label: "National ID",
                    value: state.studentModel.nationalId,
                    iconName: Icons.badge,
                  ),
                  SizedBox(height: 15),
                  CustomProfileDataContainer(
                    label: "Phone Number",
                    value: state.studentModel.phoneNumber,
                    iconName: Icons.phone,
                  ),
                  SizedBox(height: 15),
                  CustomProfileDataContainer(
                    label: "Department",
                    value: state.studentModel.departmentName,
                    iconName: Icons.account_balance_rounded,
                  ),
                  SizedBox(height: 15),
    
                  CustomProfileDataContainer(
                    label: "Academic Year",
                    value: "Level ${state.studentModel.level}",
                    iconName: Icons.school,
                  ),
                  SizedBox(height: 15),
                  InkWell(
                    onTap: () {
                      final storage = const FlutterSecureStorage();
                      storage.delete(key: 'token');
    
                      Navigator.pushReplacementNamed(
                        context,
                        LoginScreen.routeName,
                      );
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
                            Icon(Icons.logout_rounded, color: AppTheme.white),
                            const SizedBox(width: 10),
                            Text(
                              "Log Out",
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(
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
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
