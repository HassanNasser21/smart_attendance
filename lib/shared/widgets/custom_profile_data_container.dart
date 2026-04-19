import 'package:flutter/material.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class CustomProfileDataContainer extends StatelessWidget {
  final String label;
  final String value;
  final IconData iconName;
  const CustomProfileDataContainer({super.key, required this.label, required this.value, required this.iconName,});

  @override
  Widget build(BuildContext context) {
    return  Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.primaryColor, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(100),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              
              children: [
                Icon(iconName, color: AppTheme.primaryColor,size: 30,),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall!.copyWith(color: AppTheme.grey, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 4),
                    Text(
                      value,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium!.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          );
  }
}