import 'package:flutter/material.dart';
import 'models/cart.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget{
  const CartScreen({super.key});

  Future<void> _confirmClearCart(BuildContext context) async{
    final confirmed = await showDialog<bool> (
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (!context.mounted) return;

    if (confirmed == true) {
      context.read<Cart>().clear();
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          title: Text('Your Cart'),
          actions: [
            IconButton(
              onPressed: () => _confirmClearCart(context),
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Clear cart',
            ),
          ],
        ),
        body: Consumer<Cart>(
            builder: (context, cart, child){
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return ListTile(
                            title: Text('Title: ${cart.items[index].title}'),
                            subtitle: Text('Price ${cart.items[index].price.toString()}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    cart.remove(cart.items[index]);
                                  },
                                  icon: const Icon(Icons.close),
                                  tooltip: 'Remove book',
                                ),
                                IconButton(
                                  onPressed: () {
                                    cart.increment(cart.items[index]);
                                  },
                                  icon: const Icon(Icons.add),
                                  tooltip: 'Increase quantity',
                                )
                              ],
                            )
                        );
                      },
                      itemCount: cart.items.length,
                    ),
                  ),
                  Divider(height: 1, color: Colors.grey.shade300),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${cart.total} ₸',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
        )
    );
  }
}