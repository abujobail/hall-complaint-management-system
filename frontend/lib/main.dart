import 'package:flutter/material.dart';
import 'package:hall_complain_box/screen/add_complaint.dart';
import 'package:hall_complain_box/screen/admin_dashboard.dart';
import 'package:hall_complain_box/screen/complaint_details.dart';
import 'package:hall_complain_box/screen/signup_screen.dart';
import 'package:hall_complain_box/screen/user_complaints.dart';
import 'screen/sign_in_screen.dart'; // ফোল্ডারের নামসহ সঠিক পাথ

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: SignInScreen(),
));
