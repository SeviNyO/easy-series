import 'package:easy_shop/features/home/domain/product.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  final HomeViewModel viewModel;

  const new({
    super.key,
    required this.product,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                expandedHeight: MediaQuery.of(context).size.height * 0.40,
                pinned: true,
                actions: [
                  IconButton(
                    onPressed: () => viewModel.toggleFavoriteProduct(product),
                    icon: Icon(
                      viewModel.isFavorite(product.id)
                          ? Icons.favorite
                          : Icons.favorite_outline,
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: product.id,
                    child: Image.network(
                      product.thumbnail,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.error, size: 64),
                    ),
                  ),
                ),
              ),
            ],
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(product.category),
                SizedBox(height: 8),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 18,
                      color: Theme.of(context).colorScheme.tertiary,
                    ),
                    Text(product.rating.toStringAsFixed(1)),
                    SizedBox(width: 16),
                    Text('Stock: ${product.stock}'),
                  ],
                ),
                SizedBox(height: 16),
                Text(product.description),
                SizedBox(height: 16),
                Text('Brand: ${product.brand ?? 'No brand'}'),
              ],
            ),
          ),
        );
      },
    );
  }
}
