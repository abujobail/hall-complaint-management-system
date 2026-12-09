import 'dart:convert';

import 'package:hall_complain_box/models/complain_model.dart';

import '../utils/api_constants.dart';
import 'package:http/http.dart' as http;

class ComplainService {
  Future<List<ComplainModel>>getUserComplainsById(int userId) async{//take userid from user_complaints and return list in complainModel
final url=Uri.parse('${ApiConstants.baseUrl}/complains/user/$userId');//create url using this and apiConstants that define in utlis package
    final response =await http.get(url);//get api call to backend controller, GET রিকোয়েস্টে কোনো body দিতে হয় না—কারণ এখানে আমরা সার্ভারে কোনো নতুন ডাটা সেভ করতে পাঠাচ্ছি না, বরং সার্ভার থেকে ডাটা পড়তে চাচ্ছি।
    if(response.statusCode==200){
      final List<dynamic>data =jsonDecode(response.body);//response.body store json data and decode is json into dart list
      //data.map(...): এটি Dart-এর লিস্টের একটি বিল্ট-ইন মেথড। এটি data লিস্টের একদম শুরু থেকে শেষ পর্যন্ত একটি একটি করে আইটেমের ওপর দিয়ে হাঁটে।
      //item হলো একটি অস্থায়ী ভেরিয়েবল, যার ভেতরে লুপ চলার সময় data লিস্টের এক একটি কাঁচা Map এসে বসে।
      //2.
      // 	• (Arrow) দিয়ে বলা হচ্ছে: "ওই item ম্যাপটিকে ComplainModel.fromJson(item)-এ ঢুকিয়ে একটি সুন্দর ComplainModel অবজেক্ট বানিয়ে বের করো!"
      //.map() কাজ শেষে একটি অলস কালেকশন (Iterable) দেয়, সরাসরি List দেয় না
      return data.map((item)=>ComplainModel.fromJson(item)).toList();//single map return and goes to complaint model and into object from this list
    }
    else{
throw Exception(
  response.body,
);
    }
  }

}