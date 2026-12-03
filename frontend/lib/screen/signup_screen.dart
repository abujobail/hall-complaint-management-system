import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: SingleChildScrollView(
  child: Column(
    children: [
      ClipPath(
        clipper: TopCurveClipper(),
        child: Container(
          height: MediaQuery.of(context).size.height*0.42,
          width: double.infinity,
          color: Color(0xFF000000),
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.only(left: 34,bottom: 55),
          child: Transform.rotate(
              angle:-0.22,//এখানে মাইনাস (-0.22 রেডিয়ান) মান দেওয়ায় লেখাটি বাম দিক থেকে ডান দিকে হালকা উপরের কোণায় বাঁকা হয়ে গেছে (প্লাস মান দিলে নিচের দিকে বাঁকতো)।
            child: Text(
              "please sign up",
              style: GoogleFonts.jainiPurva(
               fontSize: 48,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ),
        ),
      ),
      SizedBox(height: 5),
      Container(
        width: MediaQuery.of(context).size.width * 0.85,
        height: MediaQuery.of(context).size.height * 0.50,
     padding: EdgeInsets.symmetric(horizontal: 30,vertical: 50),
     decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(50),
       color: Color(0xFFD9D9D9),
     ),
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: "name",
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.deepOrange,
                  ),
                )
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                  hintText: "email",
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.deepOrange,
                    ),
                  )
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              obscureText: true,
              decoration: InputDecoration(
                  hintText: "password",
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.deepOrange,
                    ),
                  )
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                  hintText: "room no",
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.deepOrange,
                    ),
                  )
              ),
            ),
            SizedBox(height: 40),
            SizedBox(
              height: 45,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF000000),
                  shape: StadiumBorder(),
                ),
                  onPressed: (){},

                  child: Text(
                    "sign up",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      color: Color(0xFFFFFFFF),
                    ),
                  )),
            )

          ],
        ),
      )
    ],
  ),
),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
   Path path =Path();//1. (0%, 0%): Path path = Path(); লেখার সাথে সাথে কলমটি একদম উপরে বাম কোণায় (0%, 0%) অবস্থান নেয়।
   path.lineTo(0, size.height*0.85);//initial height ,where curve start,বাম পাশ দিয়ে নিচে নামা — path.lineTo(0, size.height * 0.85)
   path.quadraticBezierTo(//বাঁকানো রেখা তৈরি
     size.width*0.65,size.height*0.85,//middle point,শুরুর বিন্দু (0%, 85%) ও কন্ট্রোল পয়েন্ট (65%, 85%): খেয়াল করুন, দুটি পয়েন্টেরই উচ্চতা 85%! এর মানে হলো,
     // কার্ভটি শুরুতে নিচে না নেমে প্রায় সমান্তরালভাবে ডানদিকে এগোতে থাকে (প্রস্থের ৬৫% পর্যন্ত চুম্বকের মতো টান থাকে)
     size.width,size.height*0.15,//শেষ বিন্দু (100%, 25%): এরপর কন্ট্রোল পয়েন্টের টান কাটিয়ে রেখাটি দ্রুত উপরের দিকে উঠে ডান প্রান্তের (100%) একদম উপরের দিকে 25% অবস্থানে গিয়ে শেষ হয়।
   );
   path.lineTo(size.width,0);//(100%, 25%) থেকে কলমটি সোজা উপরে উঠে ডানদিকের কোণায় (100%, 0%) যায় এবং অটোমেটিক শুরুর বিন্দু (0%, 0%)-এর সাথে যুক্ত হয়ে পুরো নীল শেপটি তৈরি করে।
   return path;
  }
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;



  
 
  
}
