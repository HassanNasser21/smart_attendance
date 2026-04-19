import 'package:flutter/material.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class ScanTap extends StatelessWidget {
  const ScanTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Point your camera at the QR code',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border.all(color: AppTheme.primaryColor, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            height: MediaQuery.of(context).size.height * 0.4,
            width: MediaQuery.of(context).size.width * 0.8,
            child: Icon(
              Icons.camera_alt_rounded,
              size: 50,
              color: AppTheme.grey,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Make sure you are within the lecture hall',
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(color: AppTheme.grey),
          ),
        ],
      ),
    );
  }
}
