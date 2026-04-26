import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smart_attendance/core/utils/ui_utils.dart';
import 'package:smart_attendance/core/utils/validator.dart';
import 'package:smart_attendance/features/auth/view_model/login_state.dart';
import 'package:smart_attendance/features/auth/view_model/login_view_model.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/features/home_screen.dart';
import 'package:smart_attendance/shared/widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = '/login';
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(backgroundColor: AppTheme.primaryColor),
      body: SafeArea(
        child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            reverse: true,
            child: Form(
              key: _formKey,
              child: Column(
                //mainAxisSize: MainAxisSize.min,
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
                    controller: emailController,
                    textInputType: TextInputType.emailAddress,
                    validator: Validator.validateEmail,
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
                    controller: passwordController,
                    textInputType: TextInputType.visiblePassword,
                    validator: Validator.validatePassword,
                    isPassword: true,
                  ),
                  SizedBox(height: 30),
                  BlocListener<LoginViewModel, LoginState>(
                    listener: (context, state) async {
                      if (state is LoginLoading) {
                        UIUtils.showLoading(context);
                      } else if (state is LoginSuccess) {
                        UIUtils.hideLoading(context);
                        final storage = const FlutterSecureStorage();
                        await storage.write(
                          key: "token",
                          value: state.response.token,
                        );
                              
                        Navigator.pushReplacementNamed(
                          context,
                          HomeScreen.routeName,
                          arguments: state.response.user,
                        );
                      } else if (state is LoginError) {
                        UIUtils.hideLoading(context);
                        UIUtils.showMessage(state.message);
                      }
                    },
                    child: InkWell(
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<LoginViewModel>().login(
                            emailController.text,
                            passwordController.text,
                          );
                        }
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
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: AppTheme.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      
    );
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
