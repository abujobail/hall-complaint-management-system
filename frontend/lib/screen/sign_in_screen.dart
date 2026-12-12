import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hall_complain_box/screen/admin_dashboard.dart';
import 'package:hall_complain_box/screen/signup_screen.dart';
import 'package:hall_complain_box/screen/user_complaints.dart';

import '../services/auth_service.dart';
import 'package:hall_complain_box/models/user_model.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();
  bool _isLoading = false;
  bool _isObscure = true;

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_emailController.text.trim().contains("@")) {
      _showError("enter a valid email format");
      return;
    }
    if (_passwordController.text.length < 6) {
      _showError("Password must be at least 6 characters ");
      return;
    }

    setState(() => _isLoading = true);
    try {
      final user = await _authService.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
      //যাতে উত্তর আসার আগে ইউজার চলে গেলে Navigator না চলে।
      if (!mounted)
        return; //এই স্ক্রিনটি কি এখন ইউজারের চোখের সামনে জীবিত (খোলা) আছে?" (true মানে খোলা আছে,
      // false মানে বন্ধ হয়ে গেছে)।by default true,আপনি বিরক্ত হয়ে ২ সেকেন্ডের মাথায় ফোনের Back বাটন চেপে অ্যাপ থেকে বের হয়ে গেলেন—ফলে SignInScreen মেমোরি থেকে ধ্বংস (mounted = false) হয়ে গেল!
      if (user.role == 'ADMIN') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AdminDashboard()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => UserComplaints(user: user)),
        );
      }
    } catch (e) {
      if (!mounted)
        return; //যাতে এরর আসার আগে ইউজার চলে গেলে SnackBar না দেখায়।
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceAll("Exception:", ''))),
      );
    } finally {
      if (mounted)
        setState(
          () => //finally-তে (if (mounted) setState(...))—যাতে লগইন সফল হয়ে ইউজার ইতিমধ্যেই AdminDashboard-এ চলে যাওয়ার পর পেছনের বন্ধ হয়ে যাওয়া SignInScreen-এ setState চালিয়ে এরর না দেয়!
              _isLoading = false,
        ); //if login successful mounted =false and this setstate not executed and not build
      // when catch block enter that means not complete logint then mounted=true (কারণ ইউজার এখনো লগইন স্ক্রিনেই দাঁড়িয়ে আছে),
      // 	বাটনের ঘুরন্ত চাকাটি বন্ধ (_isLoading = false) করে আবার "login" লেখাটি ফিরিয়ে আনে, যাতে ইউজার ঠিক পাসওয়ার্ড দিয়ে আবার চেষ্টা করতে পারে।
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.purpleAccent,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.795,
              width: double.infinity,
            ),
            Container(
              //orange header
              height: 357.w,
              width: double.infinity,

              decoration: BoxDecoration(
                color: const Color(0xFFC84C13),
                borderRadius: BorderRadius.circular(25.r),
              ),
              alignment: const Alignment(0, -0.35),
              child: Text(
                "Sign In",
                style: GoogleFonts.jainiPurva(
                  fontWeight: FontWeight.w700,
                  fontSize: 40.sp,
                  color: const Color(0xFFFFFFFF),
                ),
              ),
            ),
            Positioned(
              top: 272.w,
              left: 29.w,
              right: 30.w,
              // bottom:MediaQuery.of(context).size.height*0.20 ,
              bottom: 0,
              //if we not give bottom then if i want much widget then its increase height automatically
              child: Container(
                //grey card
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(50.r),
                ),
                child: Column(
                  children: [
                    Text(
                      'Welcome back',
                      style: GoogleFonts.inter(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFC84C13),
                      ),
                    ),
                    SizedBox(height: 51.w),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: TextField(
                        controller: _emailController,
                        style: TextStyle(fontSize: 16.sp),
                        decoration: InputDecoration(
                          hintText: "email",
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 15.sp,
                            color: const Color(0xFF000000),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.only(top: 0, bottom: 0),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFF000000),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 38.w),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: TextField(
                        controller: _passwordController,
                        obscureText: _isObscure,
                        // it means first  it is true it means show ... in password
                        textAlignVertical: TextAlignVertical.center,
                        //লেখা ও আইকনকে ঠিক মাঝখানে সোজা রাখবে
                        style: TextStyle(fontSize: 16.sp),
                        decoration: InputDecoration(
                          hintText: "password",
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 15.sp,
                            color: const Color(0xFF000000),
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.only(top: 0, bottom: 0),
                          suffixIconConstraints: BoxConstraints(
                            minWidth: 30.w,
                            minHeight: 24.h,
                          ),
                          //আইকনের বাড়তি জায়গা কমানো হলো
                          suffixIcon: IconButton(
                            //InputDecoration-এর ভেতরে suffixIcon মানে হলো ইনপুট বক্সের একদম ডান পাশের আইকন। আর IconButton ব্যবহার করা হয়েছে যেন ওই আইকনটিতে আঙুল দিয়ে ট্যাপ (ক্লিক) করা যায়।
                            padding: EdgeInsets.zero,
                            // IconButton-এর ভেতরের বাড়তি প্যাডিং বাদ দেওয়া হলো
                            icon: Icon(
                              _isObscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 20.sp,
                            ),
                            onPressed: () =>
                                setState(() => _isObscure = !_isObscure), //,
                          ),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFF000000),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8.w),
                    Padding(
                      padding: EdgeInsetsGeometry.only(right: 10.w),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Forgot Password",
                          style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 70.w),
                    SizedBox(
                      width: double.infinity,
                      height: 35.w,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin,
                        //here null means বাটন লক হয়ে যায় when isLoading true that means first tap login button then it true
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC84C13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(29.r),
                          ),
                        ),

                        child: _isLoading
                            ? SizedBox(
                                //আপনার বাটনের উচ্চতা যেহেতু 35, তাই ঘুরন্ত চাকাটি যেন বাটনের বাইরে না যায় সেজন্য SizedBox(height: 20, width: 20) দিয়ে ছোট করে দেওয়া হয়েছে।)
                                height: 20.w,
                                width: 20.w,
                                child: const CircularProgressIndicator(
                                  color: Colors.yellowAccent,
                                  strokeWidth: 1.5,
                                ),
                              )
                            : Text(
                                //when is loading false then it executed
                                "login",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20.sp,
                                  color: const Color(0xFFFFFFFF),
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 16.w),
                    Padding(
                      padding: EdgeInsets.only(left: 40.w),
                      child: Text.rich(
                        TextSpan(
                          text: "don't have an account?",
                          children: [
                            TextSpan(
                              text: "sign up",
                              style: GoogleFonts.inter(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w900,
                              ),
                              //এখানে ডাবল ডট (..) হলো Dart-এর Cascade Operator, যা অবজেক্ট তৈরি করার সাথে সাথেই তার onTap ফাংশনটি সেট করে দেয়।
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  //সাধারণ TextSpan কোনো ক্লিক বা ট্যাপ বুঝতে পারে না—তাই এই ক্লাসটি দিয়ে টেক্সটের ওপর ট্যাপ শনাক্ত করা হয়
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const SignupScreen(), // SignInScreen-এর ওপর নতুন করে SignupScreen খুলে দেয়, যাতে রেজিস্ট্রেশন শেষ হলে Navigator.pop(context) দিয়ে আবার এই পেজে ফিরে আসা যায়।
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
