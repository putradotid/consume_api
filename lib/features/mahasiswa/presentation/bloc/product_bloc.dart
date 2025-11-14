import 'package:consume_api/features/mahasiswa/domain/usecase/get_categories.dart';
import 'package:consume_api/features/mahasiswa/domain/usecase/get_products.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts getProducts;
  final GetCategories getCategories;

  ProductBloc({
    required this.getProducts,
    required this.getCategories,
  }) : super(const ProductState()) {
    
    on<LoadProductsEvent>((event, emit) async {
      emit(state.copyWith(loading: true));

      final products = await getProducts();
      emit(state.copyWith(loading: false, products: products));
    });

    on<LoadCategoriesEvent>((event, emit) async {
      final categories = await getCategories();
      emit(state.copyWith(categories: categories));
    });
  }
}
