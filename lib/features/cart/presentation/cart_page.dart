import 'package:easy_shop/features/cart/domain/cart_item.dart';
import 'package:easy_shop/features/cart/presentation/cart_view_model.dart';
import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  final CartViewModel viewModel;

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

        if (viewModel.items.isEmpty) {
          return Center(child: Text('Empty cart'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: viewModel.items.length,
                itemBuilder: (context, index) {
                  final CartItem item = viewModel.items[index];

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              item.thumbnail,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(Icons.error),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(
                                  item.title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text('\$${item.price.toStringAsFixed(2)}'),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () =>
                                          viewModel.decrement(item),
                                      icon: Icon(Icons.remove),
                                    ),
                                    Text('${item.quantity}'),
                                    IconButton(
                                      onPressed: () =>
                                          viewModel.increment(item),
                                      icon: Icon(Icons.add),
                                    ),
                                    Spacer(),
                                    Text(
                                      '\$${item.total.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () =>
                                viewModel.removeItem(item.productId),
                            icon: Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Text('Items: ${viewModel.totalQuantity}'),
                  Text(
                    'Total: \$${viewModel.total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
