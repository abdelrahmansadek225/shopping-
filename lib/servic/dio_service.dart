import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioService {
  final Dio _dio=Dio(
    BaseOptions(
      baseUrl: 'https://elsewedyteam.runasp.net/api',
      headers: {
        'content-Type':'application/json'
      },
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
       
    )
  );

  Future<List<dynamic>> getproduct()async{
    try{
      final response = await _dio.get('/Product/GetProducts');
    print('Full RAW API = ${response.data}');
    final data =response.data['response'];
    if(data is List){
      return data;
    }
    else{
      return [];
    }
    } catch(e){
      print('fetch product error $e');
      return [];
    }
  }

  // register user 

  Future<bool>registeruser({
    required String name,
    required String phone,
    required String email,
    required String password,


  }) async {
    try {
      final response = await _dio.post('/Register/AddUser' , 
      data: {
        'Name':name,
        'phone':phone,
        'Email':email,
        'Password':password
      }
      );
      // print('Register statues : ${response.statusCode}');
      // print('Register statues : ${response.data}');
      return response.statusCode == 200 || response.statusCode ==201;
      
    }
    catch(e){
      print('registe error : $e');
      return false;
    }

 
}
 Future <bool> loginuser({
    required String email,
    required String password
  }) async {
    try{
      final response = await _dio.post('/Login/CheckUser',
      data: {
        'Email':email,
        'Password':password
      }
      );

      return response.statusCode ==200;

    }
    catch(e){
      return false;
    }
  }
}