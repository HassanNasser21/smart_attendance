

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:smart_attendance/core/utils/ui_utils.dart';
import 'package:smart_attendance/features/taps/scan/view_models/scan_state.dart';
import 'package:smart_attendance/features/taps/scan/view_models/scan_view_model.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class ScanTap extends StatefulWidget {
  const ScanTap({super.key});

  @override
  State<ScanTap> createState() => _ScanTapState();
}

class _ScanTapState extends State<ScanTap> {
  bool isScanning = false;

  void startScan() {
    setState(() {
      isScanning = true;
    });
  }

  Future<void> onDetect(BarcodeCapture capture) async {
    final barcode = capture.barcodes.first;
    final String? qrToken = barcode.rawValue;
    print("the qr token : $qrToken");
    if (qrToken != null && qrToken.isNotEmpty) {
      final storage = const FlutterSecureStorage();
      final String? studentToken = await storage.read(key: 'token');
      context.read<ScanViewModel>().scan(studentToken!, qrToken);
    }

    setState(() {
      isScanning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScanViewModel, ScanState>(
      listener: (context, state) {
        if (state is ScanLoading) {
          UIUtils.showLoading(context);
        } else if (state is ScanSuccess) {
          UIUtils.hideLoading(context);
          _showResultDialog("Success", state.response.message!, true);
        } else if (state is ScanError) {
          UIUtils.hideLoading(context);
          _showResultDialog("Failed", state.message, false);
        }
      },
      child: Padding(
        padding:  EdgeInsets.all(32.0.w),
        child: !isScanning
            ? GestureDetector(
                onTap: startScan,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Point your camera at the QR code',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                     SizedBox(height: 20.h),
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        border: Border.all(
                          color: AppTheme.primaryColor,
                          width: 2.w,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      height: MediaQuery.of(context).size.height * 0.4,
                      width: MediaQuery.of(context).size.width * 0.8,
                      child:  Icon(
                        Icons.camera_alt_rounded,
                        size: 50.sp,
                        color: Colors.grey,
                      ),
                    ),
                     SizedBox(height: 20.h),
                    Text(
                      'Make sure you are within the lecture hall',
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium!.copyWith(color: AppTheme.grey),
                    ),
                  ],
                ),
              )
            : MobileScanner(onDetect: onDetect),
      ),
    );
  }

  void _showResultDialog(String title, String message, bool success) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title,
          style: TextStyle(
            color: success ? Colors.green : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
