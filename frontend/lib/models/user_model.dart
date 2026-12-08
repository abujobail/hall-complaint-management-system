class UserModel {
  final int userId;//2. ava-তে ছোট ও বড় পূর্ণসংখ্যার জন্য int ও Long আলাদা আছে,
  // কিন্তু Dart-এ সব পূর্ণসংখ্যার জন্য একটিই টাইপ আছে, সেটি হলো int (যা ৬৪-বিট বা Java-র Long-এর সমান বড় সংখ্যা ধরতে পারে)।
  final String name;
  final String email;
  final String roomNo;
  final String role;////1. কারণ Spring Boot যখন ইন্টারনেটে JSON পাঠায়, তখন সে Enum-কে সাধারণ টেক্সট হিসেবে পাঠায় ("role": "STUDENT"),
// তাই Dart সেটিকে String হিসেবেই রিসিভ করে।



  UserModel({//• আমরা required কীওয়ার্ড ব্যবহার করব যাতে কোনো তথ্য ছাড়া অর্ধেক UserModel তৈরি না হতে পারে।
//(বিকল্প সমাধান: {} ও required না দিয়ে সাধারণ পজিশনাল কনস্ট্রাক্টর UserModel(this.userId, this.name, ...); লেখা যেত, কিন্তু সেক্ষেত্রে ক্রম মনে রাখা কঠিন হতো
   required this.userId,
    required this.name,
    required this.email,
   required this.roomNo,
     required this.role,
  });


  //dynamic কেন লেখা হয়েছে?• কারণ JSON-এর ভেতর সব ডাটা একই টাইপের থাকে না!
  factory UserModel.fromJson(Map<String,dynamic>json){//টি একটি ফ্যাক্টরি কনস্ট্রাক্টর, যা ব্যাকএন্ড থেকে আসা JSON ম্যাপ ইনপুট নিয়ে নতুন UserModel অবজেক্ট তৈরি করে দেয়।
    return UserModel(//এটি ভেতর থেকে আসল UserModel(...) Constructor-কে ডেকে সব ডাটা বসিয়ে একটি পূর্ণাঙ্গ অবজেক্ট তৈরি করে আপনাকে রিটার্ন করে।
        userId: json["userId"],
        name: json["name"] ?? '',//JSON-এর 'name' কী থেকে নাম নেয়; আর যদি কোনো কারণে সার্ভার থেকে null আসে, তবে অ্যাপ ক্র্যাশ না করে খালি স্ট্রিং '' বসিয়ে দেয় (?? হলো Null-aware অপারেটর)।
        email: json["email"] ?? '',
        roomNo: json["roomNo"] ?? '',
        role: json["role"] ?? "STUDENT",//here is no mandatory to give 'student'  ,because student must be come inside
    );
  }


}