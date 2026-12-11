import 'package:easy_shop/features/home/domain/product.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onDelete;

  const new({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product.thumbnail,
              width: double.infinity,
              height: 180,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox(height: 180, child: Icon(Icons.error_outline)),
            ),
            const SizedBox(height: 12),
            // TEXTOS TARJETA: cambia estos Text sin tocar favoritos ni navegación.
            Text(product.title, style: Theme.of(context).textTheme.titleMedium),
            Text(product.category),
            Text('\$${product.price.toStringAsFixed(2)}'),
            Text('Rating: ${product.rating}   Stock: ${product.stock}'),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onToggleFavorite != null)
                  IconButton(
                    tooltip: isFavorite
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    onPressed: onToggleFavorite,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_outline,
                    ),
                  ),
                if (onDelete != null)
                  IconButton(
                    tooltip: 'Remove from favorites',
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
