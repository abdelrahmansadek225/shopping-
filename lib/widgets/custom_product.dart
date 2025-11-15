import 'package:flutter/material.dart';

class productitem extends StatelessWidget {
final String title ;
final String imageurl;
final double price;
final VoidCallback onprss;

  const productitem({super.key, required this.title, required this.imageurl, required this.price, required this.onprss});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onprss,
      child: Card(
        elevation: 2,
        child: Column(
          children: [
            Expanded(child: Image.network(imageurl , fit: BoxFit.cover, width: double.infinity,)),
            SizedBox(height: 6,),
            Text(title ,),
            SizedBox(height: 2,),
            Text("$price" , style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 6,)
          ],
        ),
      ),
    );
  }
}