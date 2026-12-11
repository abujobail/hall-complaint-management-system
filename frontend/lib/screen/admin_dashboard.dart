import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hall_complain_box/models/complain_model.dart';
import 'package:hall_complain_box/screen/complaint_details.dart';
import 'package:hall_complain_box/services/complain_service.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final _complainService = ComplainService(); //complainService object create
  List<ComplainModel> _complains = [];
  bool _isLoading =
      true; //true because when page open then load circular and fetch list data  from  database
  @override
  void initState() {
    super.initState();
    _fetchAllComplains();
  }

  Future<void> _fetchAllComplains() async {
    try {
      final data = await _complainService.getAllComplains();
      if (!mounted) return;

      setState(() => _complains = data);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceAll("Exception:", ''))),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _toggleStatus(int complainId) async {
    try {
      final data = await _complainService.toggleStatus(complainId);
      _fetchAllComplains(); //why here not give mounted ,_fetchAllComplains() ফাংশনটির ভেতরে ইতিমধ্যেই if (!mounted) return; সুরক্ষা দেওয়া আছে! তাই এখানে দ্বিতীয়বার লেখার দরকার হয়নি।

      //•স্ট্যাটাস বদলানোর সাথে সাথেই নতুন আপডেট হওয়া তালিকাটি নিয়ে এসে স্ক্রিন রিফ্রেশ করে।

      //when id send and together page refresh and call function fetch.. and new page update and toggle
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceAll("Exception:", ''))),
      );
    } //why not give finally block here ,,1.সুইচ টগল করার সময় পুরো স্ক্রিন সাদা করে ঘুরন্ত চাকা (_isLoading = true) দেখানো ভালো দেখায় না—তাতে অ্যাডমিনের স্ক্রল পজিশন হারিয়ে যাবে! তাই এখানে কোনো আলাদা লোডিং স্টেট না রাখায় finally ব্লকেরও প্রয়োজন পড়েনি।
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
                            'Admin',
                            style: GoogleFonts.jainiPurva(fontSize: 24),
                          ),
                          Text(
                            "mujtaba ali hall",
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
                "All complaints",
                style: GoogleFonts.jainiPurva(fontSize: 36),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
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
                    //here _complains is a list and these item  no build in ui
                    itemBuilder: (context, int index) {
                      final complain =
                          _complains[index]; //here complain just is a one object from list by  index
                      final isDone =
                          complain.status ==
                          'RESOLVED'; //5. এটি একটি শর্টকাট লজিকাল তুলনা—যদি complain.status এর মান 'RESOLVED' হয় তবে isDone-এর ভেতরে true জমা হবে, আর 'PENDING' হলে false জমা হবে।
                      return Padding(
                        // প্রতিটি কমপ্লেইন কার্ডের নিচে একটু ফাঁকা জায়গা রাখার জন্য Padding নেওয়া হয়েছে, যাতে কার্ডগুলো একটার সাথে আরেকটা লেগে না যায়।
                        padding: EdgeInsets.only(bottom: size.height * 0.02),
                        child: InkWell(
                          //// // ভবিষ্যতে এখানে ক্লিক করলে ডিটেইলস পেজে যাবে
                          onTap: () async{
                           await Navigator.push(context,
                            MaterialPageRoute(builder: (context)=> ComplaintDetails(complain: complain)));//pass complain object when tap card to details page
                            _fetchAllComplains();//
                            //আগে কেন await ও _fetchComplains() দিইনি, আর এখন কেন লাগছে?

                            //• আগে কেন দিইনি? আগে ComplaintDetails পেজটি ছিল শুধু পড়ার (Read-only) পেজ—সেখান থেকে ডাটাবেসের কোনো কিছু পরিবর্তন বা ডিলিট করার উপায় ছিল না। তাই ইউজার ওই পেজ থেকে ব্যাক করে এলে লিস্ট রিফ্রেশ করার দরকার ছিল না।
                            //• এখন কেন লাগছে? এখন ইউজার ComplaintDetails পেজে গিয়ে Delete বাটনে চাপ দিয়ে ডাটাবেস থেকে অভিযোগটি মুছে ফেলতে পারে! তাই সে যখন ডিলিট করে Navigator.pop(context) দিয়ে ফিরে আসবে, তখন পুরনো কার্ডটি স্ক্রিন থেকে সরানোর জন্যই ঠিক ফিরে আসার মুহূর্তে (await Navigator.push(...)-এর পরে) _fetchComplains() চালিয়ে লিস্ট রিফ্রেশ করা হচ্ছে!


                          },
                          borderRadius: BorderRadius.circular(40),
                          //borderRadius: BorderRadius.circular(18),: InkWell-এ ট্যাপ করলে যে পানির ঢেউয়ের মতো ইফেক্ট (Ripple) তৈরি হয়, সেটি যেন কার্ডের চারকোণা কোণ দিয়ে বাইরে বেরিয়ে না যায়—সেজন্য কার্ডের সমান গোল কোণা (18) দেওয়া হয়েছে।
                          child: Container(
                            width: double.infinity,
                            //here height not give but it auto give according to below padding
                            padding: EdgeInsets.all(size.width * 0.045),
                            //this padding
                            // in box there is element that element is padding inside
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: Color(0xFFD9D9D9),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  //here expanded have take because text is not overflow on mark as done widget
                                  child: Column(
                                    //Expanded সবসময় তার প্যারেন্টের (Parent) রাস্তার দিকে জায়গা দখল করে।here parent of column is row ,then towards row take space
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "room no :${complain.roomNo}",
                                        style: GoogleFonts.jainiPurva(
                                          fontSize: 20,
                                        ),
                                      ),
                                      Text(
                                        complain.title,
                                        maxLines: 1,
                                        //তুমি চাইলে maxLines: 2 দিতে পারো যদি কার্ডের ভেতরে অন্তত দুই লাইন লেখা দেখাতে চাও—তখন দ্বিতীয় লাইনের শেষে গিয়ে ... দেখাবে।
                                        overflow: TextOverflow.ellipsis,
                                        //text will not overflow instead fan not working ....
                                        style: GoogleFonts.jainiPurva(
                                          fontSize: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: size.width * 0.03),
                                // বামপাশের লেখাগুলো এবং ডানপাশের সুইচটির মাঝখানে স্ক্রিনের প্রস্থের ৩% ফাঁকা জায়গা তৈরি করছে, যাতে লেখা আর সুইচ গায়ে গায়ে লেগে না যায়।
                                Column(
                                  //: উপরে Switch এবং ঠিক তার নিচে Done/pending লেখাটিকে উপর-নিচে সাজানোর জন্য কলাম নেওয়া হয়েছে
                                  mainAxisSize: MainAxisSize.min,
                                  //mainAxisSize: MainAxisSize.min দেওয়ার কারণে এই কলামটি পুরো কার্ডের উচ্চতা দখল না করে শুধু সুইচ ও লেখার সমান জায়গাই নেবে।
                                  children: [
                                    Switch(
                                      value: isDone,
                                      //value: isDone: সুইচটি ডানে থাকবে (true) নাকি বামে থাকবে (false), তা সরাসরি ডাটাবেসের আসল স্ট্যাটাস দেখে ঠিক করে (ফলে অ্যাপ বন্ধ করে আবার ঢুকলেও সুইচের অবস্থা হারাবে না!)।
                                      //Switch( value: isDoneList[index],: স্ক্রিনে একটি স্লাইডিং টগল বাটন আঁকছে। value প্রোপার্টিটি isDoneList[index] থেকে চেক করছে
                                      onChanged: (bool newValue) => _toggleStatus(
                                        complain.complainId,
                                      ), //onChanged: অ্যাডমিন সুইচে চাপ দিলেই কেবল লোকাল ভেরিয়েবল না বদলে সরাসরি ব্যাকএন্ডের toggleStatus API কল করে ডাটাবেসে স্থায়ীভাবে আপডেট করে দেয়।

                                      //onChanged: অ্যাডমিন সুইচে চাপ দিলেই কেবল লোকাল ভেরিয়েবল না বদলে সরাসরি ব্যাকএন্ডের toggleStatus API কল করে ডাটাবেসে স্থায়ীভাবে আপডেট করে দেয়।
                                      //সুইচটি ডানে থাকবে (true) নাকি বামে থাকবে (false), তা সরাসরি ডাটাবেসের আসল স্ট্যাটাস দেখে ঠিক করে (ফলে অ্যাপ বন্ধ করে আবার ঢুকলেও সুইচের অবস্থা হারাবে না!)।

                                      // ইউজার যখনই সুইচটিতে আঙুল দিয়ে ট্যাপ করবে, ফ্লাটার নিজে থেকেই এই ফাংশনটি চালু করবে এবং সুইচটির নতুন অবস্থা (true বা false) newValue নামক ভেরিয়েবলের ভেতরে ভরে আমাদের হাতে তুলে দেবে।
                                      //onChanged-এ setState লাগবে না: কারণ _toggleStatus ভেতর থেকে _fetchAllComplains() কল করে এবং ওখানেই setState দেওয়া আছে! তাই শুধু লিখুন:
                                    ),
                                    Text(
                                      // this text for pending and done
                                      isDone ? "Done" : "pending",
                                      //isDone =resolved then this logic is applicable
                                      //6.  এটি চেক করছে isDoneList[index] কি true? যদি true হয় তবে স্ক্রিনে "Done" দেখাবে, আর false হলে "pending" দেখাবে।
                                      style: GoogleFonts.jainiPurva(
                                        fontSize: size.width * 0.038,
                                        color: isDone
                                            ? Colors
                                                  .green[800] //if resolve then green (isdone=resolved)
                                            : Colors.purpleAccent,
                                      ),
                                    ),
                                  ],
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
