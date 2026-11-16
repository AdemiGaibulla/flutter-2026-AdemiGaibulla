import 'package:flutter/material.dart';
import 'models/book.dart';
import 'cart_badge.dart';
import 'models/cart.dart';
import 'package:provider/provider.dart';

class BooksScreen extends StatelessWidget{
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<Cart>();

    return Scaffold(
      appBar: AppBar(
        actions: [
          CartBadge(),
        ],
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ListTile(
              title: Text(books[index].title),
              subtitle: Text(books[index].author),
              trailing: cart.items.contains(books[index])
                  ? Text('Added') :
              OutlinedButton(
                onPressed: () {
                  final ok = context.read<Cart>().add(books[index]);

                  if(ok) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Added'),
                      ),
                    );
                  }
                },
                child: Text('Add'),
              )
          );
        },
        itemCount: books.length,
      ),
    );
  }
}