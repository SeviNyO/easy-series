import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class SerieDetailPage extends StatelessWidget {
  final Serie serie;
  final HomeViewModel viewModel;

  const new({
    super.key,
    required this.serie,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.40,
            pinned: true,
            actions: [
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, child) => IconButton(
                  tooltip: 'Favorite',
                  onPressed: () => viewModel.toggleFavoriteSerie(serie),
                  icon: Icon(
                    viewModel.isFavorite(serie.id)
                        ? Icons.favorite
                        : Icons.favorite_outline,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: serie.id,
                child: Image.network(
                  serie.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error_outline, size: 64),
                ),
              ),
            ),
          ),
        ],
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                serie.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),

              Text('Genres: ${serie.genres.join(', ')}'),
              Text('Premiered: ${serie.premiered}'),
              Text('Status: ${serie.status}'),
              Text('Average Runtime: ${serie.averageRuntime}'),
              const SizedBox(height: 16),
              Text(': ${serie.summary}'),
            ],
          ),
        ),
      ),
    );
  }
}
