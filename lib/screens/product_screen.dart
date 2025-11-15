// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/Model/product_model.dart';
import 'package:quiz_app/provider/product_provider.dart';
import 'package:quiz_app/screens/productdetails.dart';
import 'package:quiz_app/widgets/custom_product.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  @override
  void initState() {   
    super.initState();

    Future.microtask(() {
      context.read<productprovider>().fetchproduct();  
    });
  }

  @override
  Widget build(BuildContext context) {

    final isloading = context.watch<productprovider>().isloading;
    final errormassege = context.watch<productprovider>().errormassege;
    final products = context.watch<productprovider>().products;

    return Scaffold(
      appBar: AppBar(title: Text('Product')),
      body: _buildBody(isloading, errormassege, products),
    );
  }
}


Widget _buildBody(
  bool isloading,String? errormassege , List product){
    if(isloading){
      return const Center(child: CircularProgressIndicator());
    }
    if(errormassege !=null){
      return  Center(child: Text("error is $errormassege"));
    }
    if (product.isEmpty){
      return const Center(child: Text('no product found'),);
    }
    return GridView.builder(
        itemCount: product.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12
          
          ), itemBuilder: (context,i){
            final p=product[i];
           return productitem(
  title: p.name,
  imageurl: p.imageUrl,
  price: p.price,
  onprss: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => productitemdetails(
          name: p.name,
          imageUrl: p.imageUrl,
          descreption: p.description,
          price: p.price,
        ),
      ),
    );
  },
);

          }
          
          
          );
  }

