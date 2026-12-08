import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddComplaint extends StatefulWidget {
  const AddComplaint({super.key});

  @override
  State<AddComplaint> createState() => _AddComplaintState();
}

class _AddComplaintState extends State<AddComplaint> {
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
                "Add Complaints",
                style: GoogleFonts.jainiPurva(fontSize: 36),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.015),
Expanded(

    child:SingleChildScrollView(
padding: EdgeInsets.symmetric(horizontal: size.width * 0.075),//3.  কার্ডটিকে ফোনের বাম ও ডান কিনারা থেকে স্ক্রিনের প্রস্থের ৭.৫% ভেতরে রাখছে—যাতে সব সাইজের ফোনেই এটি রেসপন্সিভ থাকে এবং উপরের টাইটেলের সাথে সমান লাইনে বসে।container ke
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(size.width * 0.05),//inside widget padding of container
        decoration: BoxDecoration(
          color: Color(0xFFBEB8B8),
          borderRadius: BorderRadius.circular(40),
         // border: Border.all(width: 1.5,color: Colors.deepOrange)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              maxLines: null,// লেখা যত বড় হবে বক্সটি নিজে থেকেই তত নিচে লম্বা হবে
              decoration: InputDecoration(// TextFormField-কে দেখতে কেমন হবে (রঙ, বর্ডার, ভেতরের লেখা) তা সাজানোর জন্য ডেকোরেশন শুরু হলো
                hintText: "title",
                filled: true,//এটি হলো ব্যাকগ্রাউন্ড রঙ চালু করার "অন-অফ সুইচ"। ফ্লাটারে ডিফল্টভাবে এটি false (বন্ধ) থাকে। তুমি যদি এটি true না করো, তবে পরের লাইনে fillColor: Colors.white লিখলেও বক্সের ভেতরে সাদা রঙ কাজ করবে না!
   // ফ্লাটারের TextFormField-এ ডিফল্টভাবে নিচে একটি চিকন কালো দাগ থাকে এবং ভেতরে কোনো ব্যাকগ্রাউন্ড রঙ থাকে না—তাই বক্সটিকে আধুনিক সাদা কার্ডের মতো বানাতে এই প্রোপার্টিগুলো দেওয়া হয়েছে।
                fillColor: Colors.white,//• সুইচটি true করার পর ঠিক কোন রঙ দিয়ে বক্সটি ভরাট হবে, তা এখানে বলে দেওয়া হয়েছে (যেমন এখানে সাদা রঙ Colors.white)।
//আমরা যেহেতু বক্সটিতে কোনো ফিক্সড height দিইনি, তাই contentPadding না দিলে সাদা বক্সটি একদম লেখার গায়ে চেপে চিকন হয়ে যেত (দেখতে খুব খারাপ লাগত)।
                  contentPadding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.015),// কোনো ফিক্সড height ছাড়াই বক্সের সাইজ নিয়ন্ত্রণ! লেখাটির ডানে-বামে ৪% এবং উপরে-নিচে ১.৫% রেসপন্সিভ জায়গা ফাঁকা রাখছে, ফলে লেখা বড় হলে বক্সটিও সমান অনুপাতে নিচে বাড়বে।
                border: OutlineInputBorder(//• ফ্লাটারের সাধারণ ইনপুট ফিল্ডে চারপাশে কোনো বক্স থাকে না, শুধু নিচে একটি দাগ থাকে। OutlineInputBorder দিলে চারপাশে একটি বক্স তৈরি হয় এবং borderRadius: BorderRadius.circular(15) দেওয়ায় বক্সটির চারটি কোণা স্মুথভাবে গোল হয়ে যায়।
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,//•  বক্সের চারটি কোণা গোল করার পর যদি বর্ডারটি চালু রাখো, তবে সাদা বক্সের চারপাশে একটি কালো বা নীল চিকন দাগ দেখা যায়। আমাদের বক্সটি যেহেতু এমনিতেই ধূসর কার্ডের ওপর সাদা রঙের, তাই ওই বাড়তি কালো দাগটি মুছে ফেলার জন্য BorderSide.none দেওয়া হয়েছে (যাতে বক্সটি একদম ক্লিন ও আধুনিক দেখায়)।

                )
              ),
            ),
            SizedBox(height: size.height * 0.02),
            TextFormField(
             // maxLines: 4,// শুরুতে অন্তত ৪ লাইনের মতো সুন্দর জায়গা দেখাবে
              maxLines: null, // ৪ লাইনের বেশি লিখলে বক্সটি অটোমেটিক আরও লম্বা হবে
              decoration: InputDecoration(
                hintText: "description",
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(horizontal: size.width*0.04,vertical: size.height*0.015),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                )

              ),
            ),
            SizedBox(height: size.height * 0.02),
            InkWell(
              onTap: (){},// ভবিষ্যতে এখানে ক্লিক করলে গ্যালারি/ক্যামেরা ওপেন হবে
              borderRadius: BorderRadius.circular(15),//: ট্যাপ করার সময় যে পানির ঢেউয়ের মতো ইফেক্ট (Ripple) দেখা যায়, সেটি যেন চারকোণা কোণ দিয়ে বাইরে বেরিয়ে না যায়—সেজন্য বক্সের সমান গোল কোণা (15) দেওয়া হয়েছে।
              child: Container(//1. এই InkWell-এর ভেতরে আমাদের আসল সাদা রঙের আপলোড বক্সটি তৈরি করা শুরু হলো।

              width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: size.height * 0.03),// there is no height ,height is according to padding and auto increase
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  border: Border.all(width: 1.6,color: Colors.deepOrange)
                ),
                child: Column(// একটি Column নিয়ে উপরে একটি ছবি যোগ করার আইকন (Icon) এবং ঠিক নিচে "Tap to upload image" লেখাটি উপর-নিচে সাজাব।
                      children: [
                            Icon(
                                Icons.add_a_photo_outlined,
                              size: size.width*0.1,
                              color: Colors.deepOrange,
                            ),
                        SizedBox(height: size.height * 0.008),
                        Text(
                          "upload to image",
                          style: GoogleFonts.jainiPurva(
                            fontSize: size.width * 0.045,
                            color: Colors.black87,
                          ),
                        ),

                                  ],
                ),
              ),


            ),
            SizedBox(height: size.height * 0.025),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: (){}, // ভবিষ্যতে এখানে ক্লিক করলে Spring Boot API-এ ডেটা যাবে
                 style: ElevatedButton.styleFrom(
                   backgroundColor: Colors.deepOrange,
                   padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(15),
                   ),

                 ),
                child: Text(
                  "Submit",
                  style: GoogleFonts.inter(
                    fontSize: size.width * 0.055,
                    color: Colors.black87,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    ) ,
)
        ],
      ),
    ) ;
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

