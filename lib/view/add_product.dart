import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/product.dart';
import 'cubit/product_cubit.dart';

class AddProduct extends StatelessWidget {
   AddProduct({super.key});

  final name= TextEditingController();
  final qt= TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFF151320),
      appBar: AppBar(
        backgroundColor:Color(0xFF151320),
        leading: const BackButton(color: Colors.white,),
        title: Text("Add New Item",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body:Padding(
        padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Product Name",style: TextStyle(color: Colors.white,fontSize: 19),),
              SizedBox(height: 6,),
              TextField(controller: name, style: TextStyle(color: Colors.white,fontSize: 21),decoration: InputDecoration(filled: true,fillColor: Color(0xFF111828),labelStyle: TextStyle(color: Colors.white),hintText: 'e.g.Orange',border: OutlineInputBorder(borderRadius: BorderRadius.circular(17),borderSide: BorderSide(color: Color(0xFF111828),width: 3)))),
              SizedBox(height: 14),
              Text("Quantity",style: TextStyle(color: Colors.white,fontSize: 19),),
              SizedBox(height: 13,),
              TextField(controller: qt,keyboardType: TextInputType.number, style: TextStyle(color: Colors.white,fontSize: 21),decoration: InputDecoration(filled: true,fillColor: Color(0xFF111828),labelStyle: TextStyle(color: Colors.white),hintText: 'e.g.15',border: OutlineInputBorder(borderRadius: BorderRadius.circular(17)))),
             Spacer(),
              SizedBox(
                  width: 500,
                  height: 50,
                  child:
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF7775d8)),
                onPressed: () async {
                  final product = Product(name: name.text, quantity: int.parse(qt.text), id: null);
                 await context.read<ProductCubit>().addProduct(product);
                  Navigator.pop(context);
                },
                child: Text('Save Product',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),),
              ))
            ],
          )
      ) ,
    );
  }
}
