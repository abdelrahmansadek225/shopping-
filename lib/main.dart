import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/provider/auth_provider.dart';
import 'package:quiz_app/provider/product_provider.dart';
import 'package:quiz_app/screens/Login_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>productprovider()),
      ChangeNotifierProvider(create: (_)=>Authprovider()),
    ],
    child:  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen()
    )
    );
  }
}
