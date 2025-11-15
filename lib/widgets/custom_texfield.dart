import 'package:flutter/material.dart';

class customtextformfield extends StatelessWidget {
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final bool ispass;

  const customtextformfield({super.key, required this.hint, required this.icon, required this.controller,  this.ispass=false});
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      controller: controller,
      obscureText: ispass,
      validator: (value) {
        if(value==null || value.isEmpty)return " invalid email";
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12)
        )
      ),
    );
  }
}