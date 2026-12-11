import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hall_complain_box/models/complain_model.dart';
import 'package:hall_complain_box/screen/complaint_details.dart';
import '../models/user_model.dart';

import 'package:hall_complain_box/screen/signup_screen.dart';

import '../services/complain_service.dart';
import 'add_complaint.dart';

class UserComplaints extends StatefulWidget {
  //UserComplaints (StatefulWidget): এটি হলো উইজেটের বাইরের খোলস বা দরজা—যা কখনো বদলায় না (Immutable)। অন্য পেজ (SignInScreen) থেকে যখন এই পেজে আসা হয়, তখন সবাই এই বাইরের দরজাটিকেই চেনে, তাই বাইরে থেকে পাঠানো ডাটা (user) এই দরজাতেই গ্রহণ করতে হয়!
  final UserModel user;

  //এর ভেতরে কোনো প্যারামিটার লিখলেই Dart সেটিকে Named Parameter বানিয়ে নেয়।
  //আর required দিয়েছি যাতে ভুল করেও কেউ UserComplaints() খালি রেখে কল করতে না পারে—অবশ্যই তাকে লগইন করা user অবজেক্টটি দিতে হবে।
  const UserComplaints({
    super.key,
    required this.user,
  }); //final UserModel user; ও required this.user: SignInScreen থেকে পাঠানো ইউজারের অবজেক্টটি ধরে রাখার জন্য।

  @override
  State<UserComplaints> createState() => _UserComplaintsState();
}

class _UserComplaintsState extends State<UserComplaints> {
  // এটি হলো উইজেটের ভেতরের মস্তিষ্ক বা মেমোরি—যা সারাক্ষণ বদলাতে পারে (Mutable, যেমন setState করে লিস্ট আপডেট করা)।
  final _complainService =
      ComplainService(); //complainService object create that's why we call to complain_service class
  List<ComplainModel> _complains =
      []; //: ব্যাকএন্ড থেকে আসা অভিযোগগুলোর লিস্ট জমা রাখার জন্য শুরুতে একটি খালি লিস্ট ([]) তৈরি করা হলো।
  bool _isLoading =
      true; // এখানে শুরুতেই true রাখা হয়েছে কারণ স্ক্রিন খোলার সাথে সাথেই ডাটা লোডিং শুরু হয়ে যাবে (ডাটা চলে এলে আমরা এটি false করব)
  @override
  void initState() {
    //1.initState() শুধু পেজটি প্রথমবার তৈরি হওয়ার সময় একবারই চলে—অন্য পেজ থেকে Navigator.pop করে ফিরে এলে initState() আর চলে না! তাই ফিরে আসার সাথে সাথে লিস্ট রিফ্রেশ করার জন্যই নিচে _fetchComplains() কল করা হয়েছে।(in the button )

    super
        .initState(); // Flutter-এর মূল State ক্লাসের ভেতরের জরুরি সেটআপ আগে শেষ করার জন্য এই লাইনটি সবার ওপরে লিখতেই হয়।
    _fetchComplains(); //we made custom function it goes to below function and execute that instruction
  }

  Future<void> _fetchComplains() async {
    //call this function from above method
    try {
      final data = await _complainService.getUserComplainsById(
        widget.user.userId,
      ); //•  লগইন করা বর্তমান স্টুডেন্টের আসল userId (যা SignInScreen থেকে পাস হয়ে এসেছে) সেটি সার্ভিসে পাঠানো হলো।
      if (!mounted)
        return; // if he is not still stay in this page  then no executed below code direct return ->it means
      setState(() {
        _complains = data; //data 'map list' we store _complains variable
        _isLoading =
            false; //when this page open then it is true then data is coming and then we  give false  value and then build a ui and show complains
      });
    } catch (e) {
      //নেটওয়ার্ক এরর বা সার্ভার বন্ধ থাকলে চাকা বন্ধ করে নিচে এরর মেসেজ দেখাবে।
      if (!mounted)
        return; //when data is not there or error server then catch block and that moment we will show this user is stay or not in this page
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceAll("Exception:", ''))),
      );
    } finally {
      if (mounted)
        setState(
          () => _isLoading = false
        ); //if we not give isLoading false in the try and catch then no problem this final block executed surly
    }
  }

  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipPath(
            clipper: TopCurveClipper(),
            child: Container(
              width: double.infinity,
              //height: size.height*0.40,
              height: size.height * 0.25,
              color: Colors.deepOrange,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: size.width * 0.09,
                        //// স্ক্রিনের প্রস্থের ৯% রেডিয়াস (রেসপন্সিভ)
                        backgroundImage: AssetImage('assets/images/raisa.jpeg'),
                      ),
                      SizedBox(width: size.width * 0.04),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.user.name,
                            style: GoogleFonts.jainiPurva(fontSize: 24),
                          ),
                          Text(
                            "Room ${widget.user.roomNo}",

                            // widget.user.name এবং widget.user.roomNo: যেহেতু user ভেরিয়েবলটি ওপরের StatefulWidget (UserComplaints) ক্লাসে আছে, তাই নিচের _UserComplaintsState ক্লাস থেকে সেটিকে ধরতে হলে widget. লিখতে হয়।
                            style: GoogleFonts.jainiPurva(
                              fontSize: size.width * 0.05,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.02),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: size.width * 0.080),
              child: Text(
                "my complaints",
                style: GoogleFonts.jainiPurva(fontSize: 36),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Expanded(
            child: _isLoading
                ? Center(
                    //two ternary together ,if it is true
                    // that means no data and this is initial phase and show circle avatar,if it is false that means it full complains or empty complains in database that is deprived from database
                    child: CircularProgressIndicator(),
                  )
                : _complains.isEmpty
                ? Center(
                    child: Text(
                      "nothing in the database  "
                          ",give complaints",
                      style: GoogleFonts.jainiPurva(
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                  )
                : ListView.builder(
                    //list sort by time ,
                    //it is second ternary  else
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.075,
                    ),
                    //left and right side space of card fixed
                    // padding: EdgeInsets.only(
                    //   left: size.width * 0.075,
                    //   right: size.width * 0.075,
                    //   bottom: size.height * 0.12, // বাটনের জন্য নিচে ১২% বাড়তি স্ক্রল জায়গা
                    // ),
                    //1. itemBuilder: (context, index) {: এটি লিস্টের প্রতিটি আইটেমের জন্য আলাদা আলাদা কার্ড তৈরি করার ফাংশন, যেখানে index (০, ১, ২...) দিয়ে বোঝা যাবে ইউজার ঠিক কত নম্বর কমপ্লেইনে ক্লিক করেছে।
                    itemCount: _complains.length,
                    itemBuilder: (context, int index) {
                      final complain =
                          _complains[index]; //• itemBuilder-এর ভেতরে লিস্ট থেকে index নম্বর অভিযোগটি (final complain = _complains[index];) বের করে তার roomNo, title এবং status বসিয়ে দেব।

                      return Padding(
                        // প্রতিটি কমপ্লেইন কার্ডের নিচে একটু ফাঁকা জায়গা রাখার জন্য Padding নেওয়া হয়েছে, যাতে কার্ডগুলো একটার সাথে আরেকটা লেগে না যায়।
                        padding: EdgeInsets.only(bottom: size.height * 0.02),
                        child: InkWell(
                          //// // ভবিষ্যতে এখানে ক্লিক করলে ডিটেইলস পেজে যাবে
                          onTap: ()async {
                           await Navigator.push(context,
                            MaterialPageRoute(builder: (context)=> ComplaintDetails(complain: complain)));//complain object pass to complainDetails page
                            _fetchComplains();//when
                          },
                          borderRadius: BorderRadius.circular(40),
                          //borderRadius: BorderRadius.circular(18),: InkWell-এ ট্যাপ করলে যে পানির ঢেউয়ের মতো ইফেক্ট (Ripple) তৈরি হয়, সেটি যেন কার্ডের চারকোণা কোণ দিয়ে বাইরে বেরিয়ে না যায়—সেজন্য কার্ডের সমান গোল কোণা (18) দেওয়া হয়েছে।
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(size.width * 0.045),
                            // in box there is element that element is padding inside
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: Color(0xFFD9D9D9),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "room no :${complain.roomNo}",
                                  style: GoogleFonts.jainiPurva(fontSize: 20),
                                ),
                                Text(
                                  complain.title,
                                  style: GoogleFonts.jainiPurva(fontSize: 20),
                                ),
                                Text(
                                  complain.status,
                                  style: GoogleFonts.jainiPurva(
                                    fontSize: 15,
                                    color: complain.status=='RESOLVED'?Colors.green
                                    :Colors.deepOrange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddComplaint(
                user: widget.user,
              ), //send user object no userid because next page have a multiple things that we have to dynamic(userid,roomno,name)
            ),
          );
          _fetchComplains();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFC84C13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.015,
          ),
        ),
        child: Text(
          "+ NEW",
          style: GoogleFonts.jainiPurva(fontSize: 24, color: Colors.black87),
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
    // path.lineTo(0, size.height *

    //     0.45); //initial height ,where curve start,বাম পাশ দিয়ে নিচে নামা — path.lineTo(0, size.height * 0.85)
    path.lineTo(0, size.height * 0.75);
    path.quadraticBezierTo(
      //বাঁকানো রেখা তৈরি
      // size.width * 0.5, size.height * 0.75,
      size.width * 0.5,
      size.height * 1.25,
      //গুরুত্বপূর্ণ সূত্র: বেজিয়ার কার্ভ সবসময় শুরুর উচ্চতা (0.75) এবং কন্ট্রোল পয়েন্টের উচ্চতার (1.25) ঠিক মাঝখান দিয়ে যায়! অংকের হিসেবে:0.75+1.25/2=1 rekha curve hoye thake
      //middle point,শুরুর বিন্দু (0%, 85%) ও কন্ট্রোল পয়েন্ট (65%, 85%): খেয়াল করুন, দুটি পয়েন্টেরই উচ্চতা 85%! এর মানে হলো,
      // কার্ভটি শুরুতে নিচে না নেমে প্রায় সমান্তরালভাবে ডানদিকে এগোতে থাকে (প্রস্থের ৬৫% পর্যন্ত চুম্বকের মতো টান থাকে)
      size.width,
      size.height *
          0.75, //শেষ বিন্দু (100%, 25%): এরপর কন্ট্রোল পয়েন্টের টান কাটিয়ে রেখাটি দ্রুত উপরের দিকে উঠে ডান প্রান্তের (100%) একদম উপরের দিকে 25% অবস্থানে গিয়ে শেষ হয়।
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
