import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hall_complain_box/screen/signup_screen.dart';

class UserComplaints extends StatefulWidget {
  const UserComplaints({super.key});

  @override
  State<UserComplaints> createState() => _UserComplaintsState();
}

class _UserComplaintsState extends State<UserComplaints> {
  @override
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
                            'Raisa Akter',
                            style: GoogleFonts.jainiPurva(fontSize: 24),
                          ),
                          Text(
                            "Room 429",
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
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.075),
              //left and right side space of card fixed
              // padding: EdgeInsets.only(
              //   left: size.width * 0.075,
              //   right: size.width * 0.075,
              //   bottom: size.height * 0.12, // বাটনের জন্য নিচে ১২% বাড়তি স্ক্রল জায়গা
              // ),
              //1. itemBuilder: (context, index) {: এটি লিস্টের প্রতিটি আইটেমের জন্য আলাদা আলাদা কার্ড তৈরি করার ফাংশন, যেখানে index (০, ১, ২...) দিয়ে বোঝা যাবে ইউজার ঠিক কত নম্বর কমপ্লেইনে ক্লিক করেছে।
              itemCount: 7,
              itemBuilder: (context, int index) {
                return Padding(
                  // প্রতিটি কমপ্লেইন কার্ডের নিচে একটু ফাঁকা জায়গা রাখার জন্য Padding নেওয়া হয়েছে, যাতে কার্ডগুলো একটার সাথে আরেকটা লেগে না যায়।
                  padding: EdgeInsets.only(bottom: size.height * 0.02),
                  child: InkWell(
                    //// // ভবিষ্যতে এখানে ক্লিক করলে ডিটেইলস পেজে যাবে
                    onTap: () {},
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
                            "room no :${429}",
                            style: GoogleFonts.jainiPurva(fontSize: 20),
                          ),
                          Text(
                            "fan not working",
                            style: GoogleFonts.jainiPurva(fontSize: 20),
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
        onPressed: () {},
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
