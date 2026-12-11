import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:easy_shop/features/home/presentation/serie_card.dart';
import 'package:easy_shop/features/home/presentation/serie_detail_page.dart';
import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  final HomeViewModel viewModel;

  const new({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }

        if (viewModel.favorites.isEmpty) {
          return Center(child: Text('No favorites yet'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: viewModel.favorites.length,
                itemBuilder: (context, index) {
                  final Serie serie = viewModel.favorites[index];

                  return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SerieDetailPage(
                            serie: serie,
                            viewModel: viewModel,
                          ),
                        ),
                      ),
                      child: SerieCard(
                        serie: serie,
                        onDelete: () =>
                            viewModel.removeFavoriteSerie(serie.id),
                      ),
                    );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
