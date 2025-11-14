import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProductBloc>();

    // memanggil kategori
    bloc.add(LoadCategoriesEvent());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.categories.isEmpty) {
            return const Center(child: Text("Tidak ada kategori."));
          }

          return ListView.builder(
            itemCount: state.categories.length,
            itemBuilder: (context, index) {
              final cat = state.categories[index];

              return Card(
                color: Colors.blue.shade100,
                child: ListTile(
                  leading: Image.network(
                    cat.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(cat.name),
                  subtitle: Text("ID: ${cat.id}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
