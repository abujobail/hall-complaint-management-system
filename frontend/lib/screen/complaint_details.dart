import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hall_complain_box/models/complain_model.dart';
import 'package:hall_complain_box/services/complain_service.dart';

class ComplaintDetails extends StatefulWidget {
  final ComplainModel complain;

  const ComplaintDetails({super.key, required this.complain});

  @override
  State<ComplaintDetails> createState() => _ComplaintDetailsState();
}

class _ComplaintDetailsState extends State<ComplaintDetails> {
  final _complainService = ComplainService();
  bool _isDeleting = false;

  void _confirmDelete() {
    showDialog(
      //এটি ফ্লাটারের একটি বিল্ট-ইন ফাংশন, যা বর্তমান স্ক্রিনের ওপর একটি পপ-আপ উইন্ডো দেখায়।
      context: context,
      //•বর্তমান স্ক্রিনের অবস্থান (Widget Tree-তে লোকেশন) showDialog-কে চিনিয়ে দেয়, যাতে সে বুঝতে পারে পপ-আপটি ঠিক কোন স্ক্রিনের ওপর দেখাবে।
      //builder পপ-আপ বক্সের ডিজাইন তৈরি করে।
      //এটি পপ-আপ বক্সটির নিজস্ব নতুন BuildContext। পপ-আপটি বন্ধ করার সময় এটি কাজে লাগবে।
      builder: (ctx) => AlertDialog(
        //• AlertDialogueটি ম্যাটেরিয়াল ডিজাইনের (Material Design) একটি রেডিমেড পপ-আপ কার্ড উইজেট।
        title: const Text(
          //•ডায়ালগ বক্সের একদম ওপরে বোল্ড বা বড় ফন্টে শিরোনাম দেখায়। const ব্যবহার করা হয়েছে কারণ এই লেখাটি অ্যাপ চলার সময় পরিবর্তন হবে না (এতে মেমোরি বাঁচে)।
          "Delete Complaint",
        ),
        content: const Text("Are you sure you want to delete this complaint?"),//শিরোনামের নিচে মূল প্রশ্ন বা বার্তাটি দেখায়।

      actions: [//ডায়ালগ বক্সের নিচে ডানদিকে বাটনগুলো রাখার জন্য একটি লিস্ট (List<Widget>) নেয়।

        TextButton(//কোনো ব্যাকগ্রাউন্ড ছাড়া সাধারণ টেক্সট বাটন।
            onPressed: () => Navigator.pop(ctx),//•বাটনে চাপ দিলে Navigator.pop(ctx) কল হয়, যা বর্তমান পপ-আপ ডায়ালগটি স্ক্রিন থেকে সরিয়ে দেয় (বন্ধ করে)।not this page just pop alert screen

    child: const Text('cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);//প্রথমে পপ-আপ বক্সটি বন্ধ করে
              _handleDelete();//এরপর আসল ডিলিট করার ফাংশনটি (যেমন API কল বা ডেটাবেস থেকে মুছে ফেলা) চালু করে।
            },
            child: const Text("ok", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _handleDelete() async {
    setState(() => _isDeleting = true);
    try {
      String msg = await _complainService.deleteComplainById(
        widget.complain.complainId,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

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
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back_outlined,
                          color: Colors.black87,
                        ),
                        onPressed: () => Navigator.pop(
                          context,
                        ), // this means is pop from stack and behind page is still run in ui that is all complains or my complains
                      ),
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
                            widget.complain.userName,
                            // mনে আছে আপনি ComplainModel ক্লাসটি তৈরি করার সময় ভেতরে ভেরিয়েবলের নাম দিয়েছিলেন final String userName; (এবং fromJson-এ userMap?['name'] এনে ওটার ভেতর রেখেছিলেন)? তাই ComplainModel অবজেক্ট থেকে ওই নামটি বের করতে হলে complain.userName লিখতে হবে!

                            //আপনার ফাইলটি যদি StatelessWidget হয়ে থাকে, তবে সেখানেও শুধু final ComplainModel complain; এবং const ComplaintDetails({super.key, required this.complain}); যোগ করে নিচে complain.title লিখলেই চলবে; আর StatefulWidget হলে widget.complain.title লিখতে হবে।)
                            style: GoogleFonts.jainiPurva(fontSize: 24),
                          ),
                          Text(
                            "Room ${widget.complain.roomNo}",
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
                            "room no :${widget.complain.roomNo}",
                            style: GoogleFonts.jainiPurva(
                              fontSize: size.width * 0.055,
                            ),
                          ),
                          SizedBox(width: size.width * 0.1),
                          Expanded(
                            //• Row-এর ভেতরে বামপাশের "room no : 429" লেখাটি নিজের জায়গাটুকু নেওয়ার পর ডানপাশে যতটুকু ফাঁকা জায়গা বাকি থাকে, Expanded ঠিক সেই বাকি জায়গাটুকুই তারিখের Text-কে মেপে দেয়—যাতে তারিখ কোনোভাবেই ডানপাশের সীমানা পেরিয়ে Overflow না করতে পারে!

                            //here format is ' ' not 'T' from backend
                            child: Text.rich(
                              //this time format arrive from backend ,"2026-12-11T10:30:45.123456",,,,• .split('T'): লেখাটিকে যেখানে ইংরেজি 'T' অক্ষরটি আছে, ঠিক সেখান থেকে কাঁচি দিয়ে কেটে দুই টুকরো করে একটি লিস্ট বানায়।
                              // • টুকরো [0] (বাম পাশ): "2026-12-1• টুকরো [1] (ডান পাশ): "10:30:45.123456",,,[0]: লিস্টের প্রথম অংশটি নেয়, অর্থাৎ "2026-12-11"
                              textAlign: TextAlign.end,
                              //• textAlign: TextAlign.end: যেহেতু আমরা তারিখের Text-টিকে Expanded দিয়ে ডানপাশের পুরো খালি জায়গাটি দিয়েছি, তাই লেখাটি যেন বামদিকে ঝুলে না থেকে সুন্দরভাবে ডান কিনারায় (end) গিয়ে বসে, সেজন্য এটি দেওয়া হয়েছে।
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: widget.complain.createdAt.split(
                                      ' ',
                                    )[0],
                                    style: GoogleFonts.jainiPurva(
                                      fontSize: size.width * 0.048,
                                      color: Colors.red,
                                    ),
                                  ),
                                  TextSpan(
                                    //// split('T')[1] দিয়ে ডান পাশের অংশ "10:30:45.123456" নেওয়া হয়।
                                    //     //এরপর .split('.')[0] দিয়ে ডট (.) চিহ্নের আগের অংশটুকু অর্থাৎ শুধু "10:30:45" নেওয়া হয় (মিলিসেকেন্ড বাদ দেওয়া হয়)।
                                    //     //শুরুতে "   " (তিনটি স্পেস) দেওয়া হয়েছে যেন তারিখ ও সময়ের মাঝে একটু ফাঁকা জায়গা থাকে।
                                    //     //. মিথ্যা হলে (:): যদি 'T' না থাকে, তবে খালি স্ট্রিং "" দেখাবে।
                                    text:
                                        widget.complain.createdAt.contains(' ')
                                        ? "   ${widget.complain.createdAt.split(' ').sublist(1).join('')}"
                                        : "",
                                    //• কেন .sublist(1).join(' ') দিলাম?
                                    // 	• "11-12-2026 11:39 AM"-কে স্পেস (' ') দিয়ে কাটলে ৩টি টুকরো হয়: (`11-12-2026`), (11:39), এবং `` (AM)।
                                    // 	• .sublist(1).join(' ') দিলে পরের দুটি টুকরো (11:39 ও AM) জোড়া লেগে পুরো সময়টি ("11:39 AM") বেগুনি রঙে দেখাবে!
                                    //
                                    //
                                    style: GoogleFonts.jainiPurva(
                                      fontSize: size.width * 0.052,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // child: Text(
                            //     complain.createdAt.split('T')[0],//Spring Boot থেকে তারিখটি আসে এইরকম একটি লম্বা লেখা হিসেবে: "2026-12-10T20:10:00.123".
                            //     //• .split('T') মেথডটি মাঝখানের 'T' অক্ষরটি ধরে লেখাটিকে দুই টুকরো করে একটি লিস্ট বানায়: ["2026-12-10", "20:10:00.123"].
                            //     // 	• থার্ড ব্র্যাকেট [0] দিয়ে ওই লিস্টের একদম প্রথম টুকরোটি (অর্থাৎ শুধু তারিখ "2026-12-10") তুলে নেওয়া হলো!
                            //     textAlign: TextAlign.end,//• textAlign: TextAlign.end: যেহেতু আমরা তারিখের Text-টিকে Expanded দিয়ে ডানপাশের পুরো খালি জায়গাটি দিয়েছি, তাই লেখাটি যেন বামদিকে ঝুলে না থেকে সুন্দরভাবে ডান কিনারায় (end) গিয়ে বসে, সেজন্য এটি দেওয়া হয়েছে।
                            //
                            //     style: GoogleFonts.jainiPurva(
                            //       fontSize: size.width * 0.052,color: Colors.lightBlue,
                            //     ),
                            //   ),
                          ),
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
                        widget.complain.title,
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
                        // 	• আপনি যখন AddComplaint থেকে ডেসক্রিপশন না লিখে সাবমিট করেছিলেন, তখন হয়তো ডাটাবেসে ""-এর বদলে একটি স্পেস (" ") বা অন্য কিছু সেভ হয়েছে—যা .isEmpty-তে false রিটার্ন করছে! তাই .trim().isEmpty দিলে সব খালি স্পেস কেটে ঠিকমতো চেক করবে।
                        widget.complain.description.trim().isEmpty
                            ? "No description provided"
                            : widget.complain.description,
                        //if empty then msg show or complain.descrption
                        style: GoogleFonts.jainiPurva(
                          fontSize: size.width * 0.055,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    if (widget.complain.imageData != null &&
                        widget
                            .complain
                            .imageData!
                            .isNotEmpty) //ছবি না থাকলে সার্ভার null পাঠায় (!= null তা আটকায়), আবার কোনো কারণে সার্ভার খালি স্ট্রিং "" পাঠালে .isNotEmpty তা আটকায়—দুটোই নিরাপদ থাকলে তবেই ছবি আঁকার চেষ্টা করবে!
                      // 	•  আপনি যেহেতু আগেই != null চেক করে নিয়েছেন, তাই ! চিহ্ন দিয়ে Dart-কে বলছেন: "আমি নিশ্চিত এখানে null নেই, তুমি নির্ভয়ে এটির মান ব্যবহার করো!"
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
                          //rectangular box for image
                          borderRadius: BorderRadius.circular(12),

                          // 	• ফোনের RAM (মেমোরি)-তে থাকা ওই বাইনারি ডাটা থেকে ছবিটি স্ক্রিনে এঁকে দেয়।below line
                          child: Image.memory(
                            base64Decode(widget.complain.imageData!),
                            //• MySQL ডাটাবেসে ছবিটি বাইনারি (LONGBLOB) হিসেবে সেভ থাকে, কিন্তু Spring Boot সেটিকে JSON-এর ভেতর পাঠানোর সময় এক লম্বা ইংরেজি অক্ষরের টেক্সট (Base64 String) বানিয়ে পাঠায়।
                            //1.
                            // 	• Flutter সরাসরি ওই অক্ষরগুলো থেকে ছবি আঁকতে পারে না—তাই base64Decode(...) ফাংশনটি ওই অক্ষরগুলোকে ডিকোড করে আবার আসল বাইনারি ছবির বাইটে (Uint8List) ফিরিয়ে আনে, যা Image.memory(...) স্ক্রিনে ছবি হিসেবে দেখায়!
                            //ব্যাকএন্ড থেকে আসা লম্বা Base64 টেক্সটটিকে ভেঙে আসল বাইনারি ছবির বাইট (Uint8List) বানায়।
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ), //clip round rectangular its meaning
                      ),

                    SizedBox(height: size.height * 0.025),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isDeleting ? null : _confirmDelete,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.015,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        child: _isDeleting
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text(
                                "Delete Complaint",
                                style: GoogleFonts.jainiPurva(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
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
