import 'package:consume_api/features/mahasiswa/domain/usecase/get_categories.dart';
import 'package:consume_api/features/mahasiswa/domain/usecase/get_products.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';

class ProductProvider extends ChangeNotifier {
  final GetProducts getProductsUsecase;
  final GetCategories getCategoriesUsecase;

  ProductProvider({
    required this.getProductsUsecase,
    required this.getCategoriesUsecase,
  });

  List<Product> products = [];
  List<Category> categories = [];
  bool loading = false;

  Future<void> fetchProducts() async {
    loading = true;
    notifyListeners();

    products = await getProductsUsecase();
    loading = false;
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    categories = await getCategoriesUsecase();
    notifyListeners();
  }
}
