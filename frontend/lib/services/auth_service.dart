import 'dart:convert';
import 'package:hall_complain_box/models/complain_model.dart';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../utils/api_constants.dart';

class AuthService {
  Future<UserModel> register(
    String name,
    String email,
    String password,
    // take data from signup screen and return userModel object
    String roomNo,
  ) async {
    //return usermodel type
    final url = Uri.parse(
      "${ApiConstants.baseUrl}/users/register",
    ); //${ApiConstants.baseUrl} comes from utils package ,see there and there hide 'api' ,so we can not give api just users/register give
    //final কেন? একবার url বা response তৈরি হয়ে গেলে সেটির মান আমরা আর বদলাব না—তাই মেমোরি সেফটির জন্য final দেওয়া হয়েছে।
    final response = await http.post(//send post api and take response object there many item hidden in response
      url,
      //response-এর ডাটা টাইপ কী? এর আসল টাইপ হলো http.Response (যেটি http প্যাকেজের একটি ক্লাস)।
      // এর ভেতরে সার্ভারের পাঠানো ৩টি জিনিস থাকে: response.statusCode (যেমন 200 বা 400), response.body (আসল JSON লেখা), এবং response.headers।
      headers: {"Content-Type": "Application/json"},
      body: jsonEncode({//translate json code and send to spring boot server
        'name': name,
        //• কোটেশনের ভেতরে থাকা Map-এর Key গুলো ('name', 'email', 'password', 'roomNo') অবশ্যই আপনার Spring Boot-এর User.java ক্লাসের ভেরিয়েবলের নামের সাথে ১০০% হুবহু মিলতে হবে!
        'email': email,
        'password': password,
        'roomNo': roomNo,
      }),
    );

    if (response.statusCode == 200) {
      //: ব্যাকএন্ডের ResponseEntity.ok() মানেই HTTP স্ট্যাটাস কোড 200।
      final json = jsonDecode(
        response.body,
      ); // সার্ভারের পাঠানো কাঁচা JSON টেক্সটটি ভেঙে Dart-এর Map<String, dynamic> বানানো হলো।
      return UserModel.fromJson(
        json,
      ); //ওই ম্যাপটি আমাদের তৈরি UserModel-এ পাস করে
    } else {
      throw Exception(
        response.body,
      ); //যদি ইমেইল আগে থেকেই থাকে (400 Bad Request), তবে ব্যাকএন্ডের পাঠানো "User with email ... already exists" মেসেজটি UI-তে পাঠানোর জন্য এক্সসেপশন থ্রো করা হলো।
    }
  }

  Future<UserModel> login(String email, String password) async {
    final url = Uri.parse('${ApiConstants.baseUrl}/users/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      //: ব্যাকএন্ডের ResponseEntity.ok() মানেই HTTP স্ট্যাটাস কোড 200।
      final json = jsonDecode(
        response.body,
      ); // সার্ভারের পাঠানো কাঁচা JSON টেক্সটটি ভেঙে Dart-এর Map<String, dynamic> বানানো হলো।
      return UserModel.fromJson(
        json,
      ); //ওই ম্যাপটি আমাদের তৈরি UserModel-এ পাস করে
    } else {
      throw Exception(
        response.body,
      ); //যদি ইমেইল আগে থেকেই থাকে (400 Bad Request), তবে ব্যাকএন্ডের পাঠানো "User with email ... already exists" মেসেজটি UI-তে পাঠানোর জন্য এক্সসেপশন থ্রো করা হলো।
    }
  }
}
