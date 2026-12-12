import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // CHANGED: নতুন import
import 'package:hall_complain_box/screen/splash_screen.dart';
import 'screen/sign_in_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // CHANGED: নতুন widget, .w .sp .r চালু করার জন্য
      designSize: const Size(402, 874), // CHANGED: Figma frame
      minTextAdapt: true, // CHANGED: নতুন লাইন
      builder: (context, child) {
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashScreen(),
        );
      },
    );
  }
}
