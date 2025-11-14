import 'package:equatable/equatable.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';

class ProductState extends Equatable {
  final bool loading;
  final List<Product> products;
  final List<Category> categories;
  final String? error;

  const ProductState({
    this.loading = false,
    this.products = const [],
    this.categories = const [],
    this.error,
  });

  ProductState copyWith({
    bool? loading,
    List<Product>? products,
    List<Category>? categories,
    String? error,
  }) {
    return ProductState(
      loading: loading ?? this.loading,
      products: products ?? this.products,
      categories: categories ?? this.categories,
      error: error,
    );
  }

  @override
  List<Object?> get props => [loading, products, categories, error];
}
