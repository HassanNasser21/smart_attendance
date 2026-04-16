import 'package:flutter/material.dart';
import 'package:smart_attendance/app_theme.dart';
import 'package:smart_attendance/home_screen.dart';
import 'package:smart_attendance/widgets/custom_text_form_field.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = '/login';
   LoginScreen({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(backgroundColor: AppTheme.primaryColor),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff9288F7), AppTheme.primaryColor],
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  Icons.school_sharp,
                  size: 24,
                  color: AppTheme.black,
                ),
              ),
              SizedBox(height: 30),
              Text(
                "FCAI Attendance",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 13),
              Text(
                "Welcome, Student!",
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: AppTheme.grey),
              ),
              SizedBox(height: 30),
              Text(
                "Email",
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: AppTheme.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              CustomTextFormField(
                label: "Enter your university email",
                iconName: Icons.email,
              ),
              SizedBox(height: 30),
              Text(
                "Password",
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: AppTheme.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              CustomTextFormField(
                label: "Enter your password",
                iconName: Icons.lock,
              ),
              SizedBox(height: 30),
              InkWell(
                onTap: () {
                  Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xff9288F7), AppTheme.primaryColor],
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      "Log In",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: AppTheme.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
