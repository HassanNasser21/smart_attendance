import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class CustomTextFormField extends StatefulWidget {
  final String label;
  final IconData iconName;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  final bool isPassword;

  const CustomTextFormField({
    required this.label,
    required this.iconName,
    this.validator,
    this.controller,
    this.textInputType,
    this.isPassword = false,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.textInputType,
      validator: widget.validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      obscureText: isObscure && widget.isPassword,
      decoration: InputDecoration(
        labelStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
          color: AppTheme.lightGrey,
          fontWeight: FontWeight.w500,
        ),
        labelText: widget.label,
        prefixIcon: Icon(widget.iconName, color: AppTheme.lightGrey),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isObscure = !isObscure;
                  });
                },
                icon: Icon(
                  isObscure ? Icons.visibility : Icons.visibility_off,
                  color: AppTheme.lightGrey,
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.grey), // fallback color
        ),
      ),
    );
  }
}
