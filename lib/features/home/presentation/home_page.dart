import 'package:easy_shop/features/home/domain/serie.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:easy_shop/features/home/presentation/serie_card.dart';
import 'package:easy_shop/features/home/presentation/serie_detail_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final HomeViewModel viewModel;

  const new({super.key, required this.viewModel});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hint: Text('Search series'),
                      ),
                      onSubmitted: (value) => widget.viewModel.search(value),
                    ),
                  ),
                  SizedBox(width: 8),
                  FilledButton(
                    onPressed: () =>
                        widget.viewModel.search(searchController.text),
                    child: Text('Search'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: widget.viewModel.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : widget.viewModel.errorMessage != null
                  ? Center(child: Text(widget.viewModel.errorMessage!))
                  : widget.viewModel.series.isEmpty
                  ? Center(child: Text('No series found'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 8),
                      itemCount: widget.viewModel.series.length,
                      itemBuilder: (context, index) {
                        final Serie serie =
                            widget.viewModel.series[index];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SerieDetailPage(
                                serie: serie,
                                viewModel: widget.viewModel,
                              ),
                            ),
                          ),
                          child: SerieCard(
                            serie: serie,
                            isFavorite: widget.viewModel.isFavorite(serie.id),
                            onToggleFavorite: () =>
                                widget.viewModel.toggleFavoriteSerie(serie),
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
