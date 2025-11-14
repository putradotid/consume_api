import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/product_model.dart';
import '../models/category_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<List<CategoryModel>> getCategories();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl(this.client);

  final baseUrl = "https://api.escuelajs.co/api/v1";

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await client.get(Uri.parse("$baseUrl/products"));

    if (response.statusCode == 200) {
      final List list = jsonDecode(response.body);
      return list.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await client.get(Uri.parse("$baseUrl/categories"));

    if (response.statusCode == 200) {
      final List list = jsonDecode(response.body);
      return list.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load categories");
    }
  }
}
