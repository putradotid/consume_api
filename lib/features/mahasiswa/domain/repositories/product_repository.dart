import 'package:consume_api/features/mahasiswa/domain/entities/category.dart';
import 'package:consume_api/features/mahasiswa/domain/entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<List<Category>> getCategories();
}
