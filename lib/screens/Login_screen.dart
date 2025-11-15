import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/provider/auth_provider.dart';
import 'package:quiz_app/screens/product_screen.dart';
import 'package:quiz_app/screens/signup_screen.dart';
import 'package:quiz_app/widgets/custom_bottom.dart';
import 'package:quiz_app/widgets/custom_texfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formkey=GlobalKey<FormState>();
  final emailcontroller=TextEditingController();
  final passcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final isLoading=context.watch<Authprovider>().isloading;
    return Scaffold(
      appBar: AppBar(title: Text('Login'),),
      body: Padding(padding: EdgeInsets.all(16),
      child: Form(
        key: _formkey,
        child: Column(
          children: [
            customtextformfield(hint: 'Email', icon: Icons.email, controller: emailcontroller),
            SizedBox(height: 12,),
            customtextformfield(hint: 'password', icon: Icons.lock, controller: passcontroller , ispass: true),
            SizedBox(height: 20,),
            custombtn(
              
              text: isLoading ? 'Loading...' : "Login",
               onprsd: ()async{
              if(!_formkey.currentState!.validate())return;
              final auth = context.read<Authprovider>();
              final ok = await auth.login(email: emailcontroller.text.trim(), password: passcontroller.text.trim());
              if(!mounted)return;
              if(ok){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>ProductScreen()));

              }
              else{
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("login field")));
              }
            }),
            SizedBox(height: 4,),

            TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> SignupScreen()));
            }, child: Text('don\'t have account? sign up '))
          ],
        
        ),
      ),
      ),
    );
  }
}