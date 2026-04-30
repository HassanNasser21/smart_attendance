import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_attendance/features/auth/data/data_source/remote/auth_api_remote_data_source.dart';
import 'package:smart_attendance/features/auth/data/data_source/remote/auth_remote_data_source.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/features/auth/data/repository/auth_repository.dart';
import 'package:smart_attendance/features/auth/view/login_screen.dart';
import 'package:smart_attendance/features/auth/view_model/login_view_model.dart';
import 'package:smart_attendance/features/home_screen.dart';
import 'package:smart_attendance/features/taps/history/data/data_source/history_api_data_source.dart';
import 'package:smart_attendance/features/taps/history/data/repository/history_repository.dart';
import 'package:smart_attendance/features/taps/history/view_model/history_view_model.dart';
import 'package:smart_attendance/features/taps/home/data/data_source/home_api_remote_data_source.dart';
import 'package:smart_attendance/features/taps/home/data/repository/home_repository.dart';
import 'package:smart_attendance/features/taps/home/view_model/home_view_model.dart';
import 'package:smart_attendance/features/taps/profile/data/data_source/profile_api_remote_data_source.dart';
import 'package:smart_attendance/features/taps/profile/data/data_source/profile_remote_data_source.dart';
import 'package:smart_attendance/features/taps/profile/data/repository/profile_repository.dart';
import 'package:smart_attendance/features/taps/profile/view_model/profile_view_model.dart';
import 'package:smart_attendance/features/taps/scan/data/data_source/scan_api_remote_data_source.dart';
import 'package:smart_attendance/features/taps/scan/data/data_source/scan_remote_data_source.dart';
import 'package:smart_attendance/features/taps/scan/data/repository/scan_repository.dart';
import 'package:smart_attendance/features/taps/scan/view_models/scan_view_model.dart';

void main() {
  final Dio dio = Dio();
  final AuthRemoteDataSource authRemoteDataSource = AuthApiRemoteDataSource(
    dio,
  );
  final AuthRepository authRepository = AuthRepository(authRemoteDataSource);

  final ProfileRemoteDataSource profileRemoteDataSource =
      ProfileApiRemoteDataSource(dio);
  final ProfileRepository profileRepository = ProfileRepository(
    profileRemoteDataSource,
  );

  final ScanRemoteDataSource scanRemoteDataSource = ScanApiRemoteDataSource(
    dio,
  );
  final ScanRepository scanRepository = ScanRepository(scanRemoteDataSource);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LoginViewModel>(
          create: (context) => LoginViewModel(authRepository),
        ),
        BlocProvider<ProfileViewModel>(
          create: (context) => ProfileViewModel(profileRepository),
        ),
        BlocProvider<ScanViewModel>(
          create: (context) => ScanViewModel(scanRepository),
        ),
        BlocProvider<HistoryViewModel>(
          create: (context) =>
              HistoryViewModel(HistoryRepository(HistoryApiDataSource(dio))),
        ),
        BlocProvider<HomeViewModel>(
          create: (context) =>
              HomeViewModel(HomeRepository(HomeApiRemoteDataSource(dio))),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true ,
      splitScreenMode: true,
      builder: (context, child) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
      
        routes: {
          LoginScreen.routeName: (context) => LoginScreen(),
          HomeScreen.routeName: (context) {
            final user = ModalRoute.of(context)!.settings.arguments as UserModel;
            return HomeScreen(user: user);
          },
        },
      
        home: LoginScreen(),
      );
      },
    );
  }
}
