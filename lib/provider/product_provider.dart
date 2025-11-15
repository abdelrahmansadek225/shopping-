import 'package:flutter/material.dart';
import 'package:quiz_app/Model/product_model.dart';
import 'package:quiz_app/servic/dio_service.dart';

class productprovider extends ChangeNotifier{
  final DioService _dioService =DioService();
  List <Product>products=[];
  bool isloading =false;
  String? errormassege;
  Future<void> fetchproduct() async{
    isloading=true;
    errormassege = null;
    notifyListeners();
  
  try{
    final List data=await _dioService.getproduct();
    products=data.map((item)=>Product.fromjson(item as Map<String,dynamic>)).toList();

  }
  catch(e){
    errormassege=e.toString();
    print("error message $e");
  }
  isloading=false;
  notifyListeners();
  }
}