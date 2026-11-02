import 'package:flutter/material.dart';
import 'main.dart';

class CartScreen extends StatelessWidget {
  final List<Book> items;
  final void Function(Book) onRemove;

  const CartScreen({
    super.key,
    required this.items,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text('Title: ${items[index].title}'),
                  subtitle: Text('Price ${items[index].price}'),
                  trailing: IconButton(
                    onPressed: () {
                      onRemove(items[index]);
                    },
                    icon: const Icon(Icons.close),
                  ),
                );
              },
              itemCount: items.length,
            ),
          ),
        ],
      ),
    );
  }
}