import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hall_complain_box/screen/sign_in_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
void initState(){//•  এই স্ক্রিনটি ওপেন হওয়ার সাথে সাথেই Flutter সবার আগে এই মেথডটি চালায়।
    super.initState();
    Future.delayed(const Duration(seconds: 2),(){//অ্যাপটি ২ সেকেন্ড অপেক্ষা করবে, তারপর ভেতরের কোডটি চালাবে।
      if(!mounted) return;//২ সেকেন্ড পূর্ণ হওয়ার আগেই ইউজার অ্যাপ বন্ধ করে দিলে যেন কোনো এরর না আসে, সেজন্য এই সুরক্ষা।
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const SignInScreen()));
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(25.r),
              child: Image.asset(
                'assets/images/mujtaba.jpg',
                width: 260.w,
                height: 260.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20.w),
            Text(
              "Hall Complain Box",
              style: GoogleFonts.jainiPurva(
                fontSize: 38.sp,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20.w),
            Text(
              "Mujtaba Ali Hall",
              style: GoogleFonts.jainiPurva(
                fontSize: 22.sp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
