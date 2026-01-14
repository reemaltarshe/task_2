import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_list/view/add_product.dart';
import 'package:shopping_list/view/cubit/product_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor:Color(0xFF151320),
      appBar: AppBar(
        backgroundColor: Color(0xFF7775d8),
        title: Text("Shopping List",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        centerTitle: true,

      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF7775d8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddProduct())),
        child: Icon(Icons.add,color: Colors.white,),
      ),
      body: BlocBuilder<ProductCubit,ProductState>(
          builder: (context,state) {
            if(state is ProductLoading){
              return Center(child: CircularProgressIndicator());
            }
            if (state is ProductLoaded) {
              final products = state.products;
              if (products.isEmpty) {
                return const Center(child: Text("No products"));
              }
              return GridView.builder(
                padding: EdgeInsets.all(12),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,),
                  itemBuilder:(context,i){
                    final p = state.products[i];
                    return Card(
                      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
                      margin: EdgeInsets.all(15),
                      color: Color(0xFF1e293b),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                            padding: EdgeInsets.only(left: 85,top: 10),
                            color: Color(0xFF758094),
                            icon: Icon(Icons.delete),
                            onPressed: () => context.read<ProductCubit>().deleteProduct(p.id!),
                          ),
                          Text(p.name,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 20)),
                          SizedBox(height: 7,),
                          Text('Qty: ${p.quantity}',style: TextStyle(color: Color(0xFF738091),fontSize: 16),),
                        ],
                      ),
                    );
                  }
              ); }
            if (state is ProductError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text("Press + to add product"));

          }
          )
    );
  }
}
