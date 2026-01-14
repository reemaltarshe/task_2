import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../model/product.dart';
import '../sqldb.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());

  Future<void>loadProducts() async{
    try {
      print("LOADING PRODUCTS...");
      emit(ProductLoading());
      final products = await Sqldb().getAll();
      print("COUNT = ${products.length}");
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError('Failed to load products'));
    }
  }

  Future<void>addProduct(Product product) async {
    await Sqldb().insert(product);
    await loadProducts();
  }

  Future<void>deleteProduct(int id) async {
    await Sqldb().delete(id);
    await loadProducts();
  }









  }

