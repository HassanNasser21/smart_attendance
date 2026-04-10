import 'package:flutter/material.dart';
import 'package:smart_attendance/app_theme.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final IconData iconName;

  const CustomTextFormField({required this.label, required this.iconName});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
          color: AppTheme.lightGrey,
          fontWeight: FontWeight.w500,
        ),
        labelText: label,
        prefixIcon: Icon(iconName, color: AppTheme.lightGrey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey), // fallback color
        ),
      ),
    );
  }
}
