import 'package:flutter/material.dart';

class custombtn extends StatelessWidget {
  final String text ;
  final VoidCallback onprsd;

  const custombtn({super.key, required this.text, required this.onprsd});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onprsd,
      child: Text(text),
    );
  }
}