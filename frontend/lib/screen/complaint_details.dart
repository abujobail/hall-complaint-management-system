import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ComplaintDetails extends StatelessWidget {
  const ComplaintDetails({super.key});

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
                "Details  complaint",
                style: GoogleFonts.jainiPurva(fontSize: 36),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.075),
              //3.  কার্ডটিকে ফোনের বাম ও ডান কিনারা থেকে স্ক্রিনের প্রস্থের ৭.৫% ভেতরে রাখছে—যাতে সব সাইজের ফোনেই এটি রেসপন্সিভ থাকে এবং উপরের টাইটেলের সাথে সমান লাইনে বসে।container ke
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(size.width * 0.05),
                //inside widget padding of container
                decoration: BoxDecoration(
                  color: Color(0xFFBEB8B8),
                  borderRadius: BorderRadius.circular(40),
                  // border: Border.all(width: 1.5,color: Colors.deepOrange)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.015,
                      ),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        // border: Border.all(
                        //   width: 1.5,
                        //   color: Colors.deepOrange,
                        // ),
                        //color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          Text(
                            "room no :${429}",
                            style: GoogleFonts.jainiPurva(
                              fontSize: size.width * 0.055,
                            ),
                          ),
                          SizedBox(width: size.width*0.1),
                          Text(
                            "06 Dec, 12:15 PM",
                            style: GoogleFonts.jainiPurva(
                              fontSize: size.width * 0.052,color: Colors.white,
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    Container(
                      //this container is title
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.015,
                      ),

                      //here is no height each step padding is this size if text is larger then auto height and increase space
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          width: 1.5,
                          color: Colors.deepOrange,
                        ),
                        color: Colors.white,
                      ),
                      child: Text(
                        "jani na kj n ifn  n j    ",
                        style: GoogleFonts.jainiPurva(
                          fontSize: size.width * 0.055,
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.015,
                      ),

                      //here is no height each step padding is this size if text is larger then auto height and increase space
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          width: 1.5,
                          color: Colors.deepOrange,
                        ),
                        color: Colors.white,
                      ),
                      child: Text(
                        "jani na kj n ifn  n j   jfk  jf jf  jf  jf  ig  jf  j fjk  j fj  jf  kf  jf  jf  k  fk fj fk fk f f fd vsv eg  fs  ",
                        style: GoogleFonts.jainiPurva(
                          fontSize: size.width * 0.055,
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.015,
                      ),

                      //here is no height each step padding is this size if text is larger then auto height and increase space
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          width: 1.5,
                          color: Colors.deepOrange,
                        ),
                        color: Colors.white,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          "assets/images/raisa.jpeg",
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.025),
                  ],
                ),
              ),
            ),
          ),
        ],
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
