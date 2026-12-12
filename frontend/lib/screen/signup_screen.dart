import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; //// CHANGED: নতুন import, .w .h .sp .r এর জন্য
import 'package:hall_complain_box/screen/sign_in_screen.dart';

import '../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController =
      TextEditingController(); //এটি একটি লিসেনার অবজেক্ট যা name বক্সের ভেতরের লেখা সারাক্ষণ ট্র্যাক করে; পরে _nameController.text লিখলেই লেখাটি পাওয়া যাবে। (একইভাবে বাকি ৩টি বক্সের জন্য ৩টি কন্ট্রোলার)।
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _roomNoController = TextEditingController();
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
    //ইউজার যখন SignupScreen থেকে বের হয়ে অন্য পেজে চলে যাবে, তখন এই ৪টি কন্ট্রোলার যেন ফোনের RAM দখল করে না রাখে, সেজন্য dispose() মেথডে এগুলো বন্ধ করে দিতে হয়।
    _nameController
        .dispose(); //: স্ক্রিনটি বন্ধ হওয়ার মুহূর্তে Flutter নিজে থেকেই এই মেথডটি কল করে।
    _emailController.dispose();
    _passwordController.dispose();
    _roomNoController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    if (_passwordController.text.length < 6) {
      _showError("password must be at least 6 characters");
      return;
    }
    if (!_emailController.text.trim().contains('@')) {
      _showError("Please enter a valid email address");
      return;
    }
    if (_roomNoController.text.trim().isEmpty) {
      _showError("Enter your room no ");
      return;
    }
    if (_nameController.text.trim().isEmpty) {
      _showError("Please Enter your name ");
      return;
    }
    setState(
      () => _isLoading = true,
    ); // স্ক্রিন রিফ্রেশ হয়ে বাটনের "sign up" লেখা বদলে ঘুরন্ত চাকা (Spinner) দেখাবে!
    try {
      final user = await _authService.register(
        //: চারটি তথ্য Spring Boot-এ পাঠিয়ে অপেক্ষা (await) করে; সফল হলে ব্যাকএন্ড থেকে আসা UserModel অবজেক্ট,that object help in this code
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
        _roomNoController.text.trim(),
      );
      if (!mounted)
        return; //: ইন্টারনেট থেকে উত্তর আসতে ১-২ সেকেন্ড সময় লাগে। এরই মধ্যে ইউজার যদি ব্যাক বাটন চেপে স্ক্রিন ছেড়ে চলে যায়,
      // তবে এই পেজটি আর স্ক্রিনে নেই (mounted == false)—তখন return দিয়ে ফাংশনটি ওখানেই থামিয়ে দেওয়া হয় যাতে context খুঁজে না পেয়ে অ্যাপ ক্র্যাশ না করে।
      ScaffoldMessenger.of(context).showSnackBar(
        //টি Flutter-এর বিল্ট-ইন পপ-আপ বার দেখানোর কমান্ড। of(context) দিয়ে বর্তমান স্ক্রিনের Scaffold খুঁজে বের করে তার নিচে একটি কালো পপ-আপ বার (SnackBar) ভাসিয়ে তোলে।
        SnackBar(
          content: Text('welcome ${user.name}! Registration successful'),

          //• ফোনের স্ক্রিনের একদম নিচের অংশে একটি কালো রঙের ভাসমান বার (SnackBar) উঠে ২-৩ সেকেন্ডের জন্য এই লেখাটি দেখাবে!
        ),
      );
      Navigator.pop(
        context,
      ); //pushReplacement দিলে মেমোরিতে একটি নতুন SignInScreen তৈরি হয়।•
      // কিন্তু Navigator.pop(context); দিলে বর্তমান SignupScreen-টি বন্ধ হয়ে যাবে এবং পেছনে আগে থেকেই খোলা থাকা আসল SignInScreen-এ একদম স্মুথলি ফিরে যাবে!
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        //• মনে আছে আপনি AuthService-এ লিখেছিলেন: throw Exception(response.body);?Dart যখন Exception(...) অবজেক্টকে e.toString() করে লেখায় রূপান্তর করে,
        // তখন সে নিজে থেকেই লেখার শুরুতে "Exception: " শব্দটি জুড়ে দেয় (যেমন: "Exception: User with email already exists")।3.
        // 	• .replaceAll('Exception: ', '') মেথডটি ওই অপ্রয়োজনীয় "Exception: " শব্দটিকে খুঁজে বের করে ফাঁকা ('') করে দেয়, যাতে ইউজার পরিষ্কারভাবে শুধু আসল মেসেজটি দেখতে পায়!
        SnackBar(
          content: Text(e.toString().replaceAll("Exception:", '')),
        ), //: e.toString() এররটিকে লেখায় রূপান্তর করে, আর .replaceAll('পুরনো লেখা', 'নতুন লেখা') মেথডটি
        // ওই লেখার ভেতর থেকে বাড়তি "Exception: " শব্দটি মুছে ফাঁকা ('') করে দেয়। "Exception: Incorrect password" না দেখে পরিষ্কারভাবে "Incorrect password" দেখতে পায়।
      );
    } finally {
      if (mounted)
        setState(
          () => _isLoading = false,
        ); // ইউজার ভুল ইমেইল দিয়েছে (catch ব্লকে গেছে)—তখন তো সে অন্য পেজে যাবে না, এই পেজেই থাকবে! তখন _isLoading = false না করলে বাটনের চাকা সারাজীবন ঘুরতেই থাকবে এবং ইউজার আর দ্বিতীয়বার বাটনে চাপ দিতে পারবে না!
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                ClipPath(
                  clipper: TopCurveClipper(),
                  child: Container(
                    height: 367.w,
                    //MediaQuery.of(context).size.height * 0.42
                    width: double.infinity,
                    color: const Color(0xFF000000),
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.only(left: 34.w, bottom: 55.w),
                    child: Transform.rotate(
                      angle: -0.22,

                      //এখানে মাইনাস (-0.22 রেডিয়ান) মান দেওয়ায় লেখাটি বাম দিক থেকে ডান দিকে হালকা উপরের কোণায় বাঁকা হয়ে গেছে (প্লাস মান দিলে নিচের দিকে বাঁকতো)।
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "please sign up",
                          style: GoogleFonts.jainiPurva(
                            fontSize: 48.sp,
                            color: const Color(0xFFFFFFFF),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.only(left: 15.w, top: 8.w),
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back_outlined,
                        size: 24.sp,
                        color: Colors.white,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5.w),
            Container(
              width: 342.w,
              // height: MediaQuery.of(context).size.height * 0.50,//auto height increase acoroding to padding below
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 50.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50.r),
                color: const Color(0xFFD9D9D9),
              ),
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    style: TextStyle(fontSize: 16.sp),
                    decoration: InputDecoration(
                      hintText: "name",
                      hintStyle: TextStyle(fontSize: 16.sp),
                      //nতুন লাইন, hint-এর font size
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepOrange),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.w),
                  TextFormField(
                    controller: _emailController,
                    style: TextStyle(fontSize: 16.sp),
                    decoration: InputDecoration(
                      hintText: "email",
                      hintStyle: TextStyle(fontSize: 16.sp),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepOrange),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.w),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _isObscure,
                    textAlignVertical: TextAlignVertical.center,
                    //লেখা ও আইকনকে ঠিক মাঝখানে সোজা রাখবে
                    style: TextStyle(fontSize: 16.sp),
                    decoration: InputDecoration(
                      hintText: "password",
                      hintStyle: TextStyle(fontSize: 16.sp),
                      suffixIconConstraints: BoxConstraints(
                        minWidth: 30.w,
                        minHeight: 24.h,
                      ),
                      ////আইকনের বাড়তি জায়গা কমানো হলো
                      suffixIcon: IconButton(
                        //padding: EdgeInsets.zero,
                        icon: Icon(
                          _isObscure ? Icons.visibility_off : Icons.visibility,
                          size: 20.sp,
                        ),
                        onPressed: () =>
                            setState(() => _isObscure = !_isObscure),
                      ),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepOrange),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.w),
                  TextFormField(
                    controller: _roomNoController,
                    style: TextStyle(fontSize: 16.sp),
                    decoration: InputDecoration(
                      hintText: "room no",
                      hintStyle: TextStyle(fontSize: 16.sp),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepOrange),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.w),
                  SizedBox(
                    height: 45.w,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF000000),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: _isLoading ? null : _handleSignup,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              "sign up",
                              style: GoogleFonts.jainiPurva(
                                fontSize: 20.sp,
                                color: const Color(0xFFFFFFFF),
                              ),
                            ),

                      // child: Text(
                      //   "sign up",
                      //   style: GoogleFonts.inter(
                      //     fontSize: 20,
                      //     color: Color(0xFFFFFFFF),
                      //   ),
                      // ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path =
        Path(); //1. (0%, 0%): Path path = Path(); লেখার সাথে সাথে কলমটি একদম উপরে বাম কোণায় (0%, 0%) অবস্থান নেয়।
    path.lineTo(
      0,
      size.height * 0.85,
    ); //initial height ,where curve start,বাম পাশ দিয়ে নিচে নামা — path.lineTo(0, size.height * 0.85)
    path.quadraticBezierTo(
      //বাঁকানো রেখা তৈরি
      size.width * 0.65,
      size.height * 0.85,
      //middle point,শুরুর বিন্দু (0%, 85%) ও কন্ট্রোল পয়েন্ট (65%, 85%): খেয়াল করুন, দুটি পয়েন্টেরই উচ্চতা 85%! এর মানে হলো,
      // কার্ভটি শুরুতে নিচে না নেমে প্রায় সমান্তরালভাবে ডানদিকে এগোতে থাকে (প্রস্থের ৬৫% পর্যন্ত চুম্বকের মতো টান থাকে)
      size.width,
      size.height *
          0.15, //শেষ বিন্দু (100%, 25%): এরপর কন্ট্রোল পয়েন্টের টান কাটিয়ে রেখাটি দ্রুত উপরের দিকে উঠে ডান প্রান্তের (100%) একদম উপরের দিকে 25% অবস্থানে গিয়ে শেষ হয়।
    );
    path.lineTo(
      size.width,
      0,
    ); //(100%, 25%) থেকে কলমটি সোজা উপরে উঠে ডানদিকের কোণায় (100%, 0%) যায় এবং অটোমেটিক শুরুর বিন্দু (0%, 0%)-এর সাথে যুক্ত হয়ে পুরো নীল শেপটি তৈরি করে।
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
