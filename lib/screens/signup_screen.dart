import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/provider/auth_provider.dart';
import 'package:quiz_app/screens/Login_screen.dart';
import 'package:quiz_app/widgets/custom_bottom.dart';
import 'package:quiz_app/widgets/custom_texfield.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isloading=context.watch<Authprovider>().isloading;
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                customtextformfield(
                  hint: "Name",
                  icon: Icons.person,
                  controller: nameController,
                ),
                const SizedBox(height: 12),

                customtextformfield(
                  hint: "Phone",
                  icon: Icons.phone,
                  controller: phoneController,
                ),
                const SizedBox(height: 12),

                customtextformfield(
                  hint: "Email",
                  icon: Icons.email,
                  controller: emailController,
                ),
                const SizedBox(height: 12),

                customtextformfield(
                  hint: "Password",
                  icon: Icons.lock,
                  controller: passController,
                  ispass: true,
                ),
                const SizedBox(height: 20),

                custombtn(
                  text: isloading ? 'LOADING ...': "Sign Up",
                  onprsd: () async{
                    if (!_formKey.currentState!.validate()) return;
                    final auth = context.read<Authprovider>();
                    final ok = await auth.register(name: nameController.text.trim(), phone: phoneController.text, email: emailController.text, password: passController.text);
                    if(!mounted)return;
                    if(ok){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('registered success')));
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    }
                    else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('registered failed')));

                    }
                  },
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: const Text("Already have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}