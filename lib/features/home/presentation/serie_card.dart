import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:flutter/material.dart';

class SerieCard extends StatelessWidget {
  final Serie serie;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onDelete;

  const new({
    super.key,
    required this.serie,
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
              serie.image,
              width: double.infinity,
              height: 180,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox(height: 180, child: Icon(Icons.error_outline)),
            ),
            const SizedBox(height: 12),
            Text(serie.name, style: Theme.of(context).textTheme.titleMedium),
            Text(serie.language),
            Text(serie.status),
            Text(serie.averageRuntime),
            Text(serie.summary),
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
