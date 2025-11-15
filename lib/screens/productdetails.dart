import 'package:flutter/material.dart';
class productitemdetails extends StatelessWidget {
final String name;
final String imageUrl;
final String descreption;
final double price;

  const productitemdetails({super.key, required this.name, required this.imageUrl, required this.descreption, required this.price});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text('prduct details'),),
      body: Padding(padding: EdgeInsets.all(16),
      child: ListView(
        children: [
          Image.network(imageUrl , height: 250, fit: BoxFit.cover,),
          SizedBox(height: 16,),
          Text(name , style: TextStyle(fontSize: 22, ),),
          SizedBox(height: 16,),
          Text("$price"),
          SizedBox(height: 16,),
          Text(descreption)


        ],
      ),
      ),
    );
  }
}