import 'package:consume_api/features/mahasiswa/data/data_source/product_remote_datasource.dart';
import 'package:consume_api/features/mahasiswa/data/repositories/product_repository_impl.dart';
import 'package:consume_api/features/mahasiswa/domain/usecase/get_categories.dart';
import 'package:consume_api/features/mahasiswa/domain/usecase/get_products.dart';
import 'package:consume_api/features/mahasiswa/presentation/bloc/product_bloc.dart';
import 'package:consume_api/features/mahasiswa/presentation/pages/product_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

void main() {
  final client = http.Client();
  final ds = ProductRemoteDataSourceImpl(client);
  final repo = ProductRepositoryImpl(ds);

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => ProductBloc(
          getProducts: GetProducts(repo),
          getCategories: GetCategories(repo),
        ),
        child: ProductPage(),
      ),
    ),
  );
}
