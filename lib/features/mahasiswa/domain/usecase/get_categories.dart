import 'package:consume_api/features/mahasiswa/domain/repositories/product_repository.dart';
import '../entities/category.dart';

class GetCategories {
  final ProductRepository repository;
  GetCategories(this.repository);

  Future<List<Category>> call() async {
    return await repository.getCategories();
  }
}
