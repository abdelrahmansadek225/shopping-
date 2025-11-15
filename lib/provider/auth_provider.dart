import 'package:flutter/material.dart';
import 'package:quiz_app/servic/dio_service.dart';
class Authprovider extends ChangeNotifier{
  final DioService _dioService = DioService();
  bool isloading=false;
  Future <bool>register({
    required String name,
    required String phone,
    required String email,
    required String password,
  })async{
    isloading=true;
    notifyListeners();

    final ok= await _dioService.registeruser(name: name, phone: phone, email: email, password: password);
    isloading=false;
    notifyListeners();
    return ok;
  }
  Future<bool>login({
    required String email,
    required String password,
  })async {
    isloading=true;
    notifyListeners();
    final ok = await _dioService.loginuser(email: email, password: password);
    isloading=false;
    notifyListeners();
    return ok;
  }
}