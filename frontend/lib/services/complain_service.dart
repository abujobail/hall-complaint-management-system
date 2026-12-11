import 'dart:convert';
import 'dart:io';

import 'package:hall_complain_box/models/complain_model.dart';
import 'package:hall_complain_box/models/user_model.dart';

import '../utils/api_constants.dart';
import 'package:http/http.dart' as http;

class ComplainService {
  Future<List<ComplainModel>> getUserComplainsById(int userId) async {
    //take userid from user_complaints and return list in complainModel
    final url = Uri.parse(
      '${ApiConstants.baseUrl}/complains/user/$userId',
    ); //create url using this and apiConstants that define in utlis package
    final response = await http.get(
      url,
    ); //get api call to backend controller, GET রিকোয়েস্টে কোনো body দিতে হয় না—কারণ এখানে আমরা সার্ভারে কোনো নতুন ডাটা সেভ করতে পাঠাচ্ছি না, বরং সার্ভার থেকে ডাটা পড়তে চাচ্ছি।
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(
        response.body,
      ); //response.body store json data and decode is json into dart list
      //data.map(...): এটি Dart-এর লিস্টের একটি বিল্ট-ইন মেথড। এটি data লিস্টের একদম শুরু থেকে শেষ পর্যন্ত একটি একটি করে আইটেমের ওপর দিয়ে হাঁটে।
      //item হলো একটি অস্থায়ী ভেরিয়েবল, যার ভেতরে লুপ চলার সময় data লিস্টের এক একটি কাঁচা Map এসে বসে।
      //2.
      // 	• (Arrow) দিয়ে বলা হচ্ছে: "ওই item ম্যাপটিকে ComplainModel.fromJson(item)-এ ঢুকিয়ে একটি সুন্দর ComplainModel অবজেক্ট বানিয়ে বের করো!"
      //.map() কাজ শেষে একটি অলস কালেকশন (Iterable) দেয়, সরাসরি List দেয় না
      return data
          .map((item) => ComplainModel.fromJson(item))
          .toList(); //single map return and goes to complaint model and into object from this list
    } else {
      throw Exception(response.body);
    }
  }

  Future<ComplainModel> createComplain({
    //take these parameter from add_complaints class
    //these variables is same to complainController in backend ,,this name give from me not compiler ,,it is changeable
    required int userId,
    required String title,
    String? description,
    File?
    imageFile, //: গ্যালারি থেকে ইউজার যে ছবিটি সিলেক্ট করবে, সেটি ফোনের মেমোরিতে একটি File হিসেবে থাকবে; আর ছবি না দিলে null হবে।
  }) async {
    //1.HTTP প্রোটোকলের নিয়ম অনুযায়ী, MultipartRequest-এর request.fields হলো একটি Map<String, String> (অর্থাৎ কী এবং ভ্যালু—দুটোই বাধ্যতামূলকভাবে String হতে হবে)। তাই int userId-কে .toString() দিয়ে "2" বানানো হয়েছে; আর Spring Boot-এ পৌঁছানোর পর @RequestParam("userId") Long userId নিজে থেকেই ওই "2"-কে আবার Long সংখ্যায় রূপান্তর করে নেয়!

    final url = Uri.parse('${ApiConstants.baseUrl}/complains/complain');
    final request = http.MultipartRequest(
      'POST',
      url,
    ); //এটি একটি মাল্টিপার্ট ফর্ম রিকোয়েস্ট প্যাকেট তৈরি করে, যার ভেতরে টেক্সট (fields) এবং ফাইল (files) একসাথে ভরা যায়।
    request.fields['userId'] = userId
        .toString(); // মাল্টিপার্ট ফর্মের সব টেক্সট ফিল্ড অবশ্যই String হতে হয়—তাই সংখ্যা userId-কে .toString() দিয়ে লেখা বানিয়ে আপনার @RequestParam("userId")-এর নামে রাখা হলো।
    request.fields['title'] =
        title; //request.fields হলো একটি Map (লকার)। থার্ড ব্র্যাকেট ['title'] দিয়ে ওই ম্যাপে একটি নতুন কী (Key) তৈরি করা হলো—যার নাম আপনার Java কন্ট্রোলারের @RequestParam("title")-এর সাথে হুবহু মিলতে হবে—এবং ডানপাশের title ভেরিয়েবলের লেখাটি তার ভেতরে রাখা হলো।
    if (description != null && description.isNotEmpty) {
      //• যেহেতু ব্যাকএন্ডে description অপশনাল (required = false), তাই ইউজার কিছু লিখলেই কেবল এটি পাঠানো হবে।

      request.fields['description'] = description;
    }
    if (imageFile != null) {
      request.files.add(
        //request হলো একটি MultipartRequest অবজেক্ট (যা সাধারণত ফাইল ও টেক্সট একসাথে সার্ভারে পাঠাতে ব্যবহৃত হয়)। .files হলো একটি লিস্ট যেখানে সব ফাইল জমা থাকে, এবং .add() দিয়ে নতুন ফাইলটি সেই লিস্টে যোগ করা হচ্ছে
        await http.MultipartFile.fromPath(
          'image',
          imageFile.path,
        ), //this 'image' name  same to backend parameter in complainController
        //fromPath: ফোনের মেমোরিতে থাকা ফাইলের লোকেশন (Path) থেকে ফাইলটিকে নেটওয়ার্কে পাঠানোর উপযোগী একটি MultipartFile-এ রূপান্তর করে।
        //'image': এটি হলো Field Name বা Key। ব্যাকএন্ড/সার্ভার (API) এই নামেই ছবিটিকে চিনবে এবং রিসিভ করবে।
        //imageFile.path: আপনার ফোনে ছবিটি ঠিক কোন ফোল্ডারে বা লোকেশনে আছে, তার ঠিকানা।
        //• await: ফোনের স্টোরেজ থেকে ফাইলটি রিড করতে কিছুটা সময় লাগে (Asynchronous কাজ)। তাই ফাইলটি পুরোপুরি তৈরি না হওয়া পর্যন্ত কোড এখানে অপেক্ষা করবে।
      );
    }

    final streamResponse = await request
        .send(); //• request.send(): এতক্ষণ ধরে আপনি যে ডাটা এবং ছবি request-এর ভেতর সাজালেন, এই কমান্ডের মাধ্যমে তা ইন্টারনেট হয়ে সার্ভারে পাঠানো হয়।• streamedResponse: সাধারণ রিকোয়েস্টের মতো এটি সরাসরি সম্পূর্ণ উত্তর দেয় না, বরং Stream (অল্প অল্প করে ডাটা প্রবাহ) আকারে সার্ভার থেকে রেসপন্স নিয়ে আসে, যাতে বড় ফাইল আদান-প্রদানে অ্যাপ হ্যাং না করে।

    final response = await http.Response.fromStream(
      streamResponse,
    ); //http.Response.fromStream(...): আগের লাইনে পাওয়া streamedResponse সরাসরি পড়া বা ব্যবহার করা একটু কঠিন। তাই এই ফাংশনটি পুরো স্ট্রিম ডাটা একত্রিত করে একটি সাধারণ http.Response অবজেক্টে রূপান্তর করে।
    //• এরপর আপনি খুব সহজেই response.statusCode (যেমন: 200 হলে সফল) অথবা response.body (সার্ভার থেকে আসা JSON ডাটা) ব্যবহার করতে পারবেন।

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return ComplainModel.fromJson(data);
    } else {
      throw Exception(response.body);
    }
  }

  Future<List<ComplainModel>> getAllComplains() async {
    final url = Uri.parse('${ApiConstants.baseUrl}/complains');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      //1. data.map((item) => ...): data লিস্টের প্রতিটি এলিমেন্ট (item, যা আসলে একটি Map<String, dynamic>) এর ওপর লুপ চালায়।
      //. ComplainModel.fromJson(item): প্রতিটি Map-কে আপনার তৈরি করা ComplainModel ক্লাসের ফ্যাক্টরি কনস্ট্রাক্টরে পাঠায়, যা Map থেকে ডেটা নিয়ে একটি টাইপ-সেফ ComplainModel অবজেক্ট তৈরি করে।
      return data.map((item) => ComplainModel.fromJson(item)).toList();
    } else {
      throw Exception(response.body);
    }
  }
  
  Future<ComplainModel>toggleStatus(int complainId)async{// take from admin dashboard this id
    final url=Uri.parse('${ApiConstants.baseUrl}/complains/$complainId/status');
    final response=await http.put(url);
    if(response.statusCode==200){
      final data=jsonDecode(response.body);
      return ComplainModel.fromJson(data);
    }else{
      throw Exception(response.body);
    }
  }

  Future<String>deleteComplainById(int complainId)async{//it returns just msg
    final url=Uri.parse("${ApiConstants.baseUrl}/complains/$complainId");
    final response=await http.delete(url);

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception(response.body);
    }
  }

}
