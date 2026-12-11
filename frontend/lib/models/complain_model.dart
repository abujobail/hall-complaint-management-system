class ComplainModel {
  final int complainId;
  final String title;
  final String description;
  final String? imageData;
  final String status;
  final String createdAt;
  final String userName;//inside complain class in backend there is a foreign key that is User user ,
  // ,but here  inside user object ,we take just user and roomNo ,,this varibale store as roomNo and userName
  // •
  // 	• আপনি চাইলে final UserModel user; রাখতে পারতেন (তখন কার্ডে লিখতে হতো complain.user.roomNo)।
  // 	কিন্তু fromJson-এর ভেতরেই json['user']['roomNo'] ভেঙে সরাসরি roomNo ভেরিয়েবলে রেখে দিলে UI কোড অনেক ছোট ও সহজ (complain.roomNo) হয়।
  final String roomNo;

  ComplainModel({//constructor set the value
   required this.complainId,
    required this.title,
    required this.description,
     this.imageData,//এর আগে required দেওয়া হয়নি, কারণ ছবি অপশনাল—না থাকলে এটি অটোমেটিক null হয়ে থাকবে।
     required this.status,
   required this.createdAt,
   required this.userName,//this name use complain model and in complains_details file ,this name use
   required this.roomNo,
  });
  
factory ComplainModel.fromJson(Map<String,dynamic>data){
final userMap=data["user"] as Map<String,dynamic>?;//• data['user']: পুরো অভিযোগের ম্যাপ থেকে 'user' কী-এর ভেতরে থাকা অংশটুকু বের করা হলো।here user is a object
  //• as Map<String, dynamic>? (Type Casting): json['user'] যেহেতু শুরুতে dynamic টাইপের, তাই Dart জানে না যে এটি আসলে একটি ম্যাপ (Map)। এই অংশটুকু দিয়ে Dart-কে স্পষ্ট করে বলা হয়: "এটিকে একটি Map<String, dynamic> হিসেবে ধরে নাও (আর যদি কোনো কারণে null আসে, তবে ? চিহ্নের কারণে এরর দিও না)"।
return ComplainModel(//this is pass to constructor above
  complainId: data["complainId"],
  title: data["title"] ?? "",
  description: data["description"] ?? "",

//যেহেতু imageData Nullable (String?), তাই এখানে ?? '' দেওয়ার দরকার নেই—ছবি না থাকলে সরাসরি null সেট হবে।
  imageData: data["imageData"],//here no option because if no image then auto set null,that is i want
  status: data["status"] ?? "",
  createdAt: data["createdAt"] ?? "",
  userName: userMap?["name"]?? "unknown",//•  userMap?['name'] লেখার অর্থ: "যদি userMap খালি না হয় (!= null), তবে তার ভেতর থেকে 'name' বের করো"।

  roomNo: userMap?["roomNo"]??'N/A',
);
}


}