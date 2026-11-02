import 'package:flutter/material.dart';
import 'main.dart';
import 'cart_badge.dart';

class BooksScreen extends StatelessWidget{
  final List<Book> cart;
  final List<Book> books;
  final void Function(Book) onAdd;
  final int total;

  const BooksScreen({super.key, required this.cart,required this.books, required this.onAdd, required this.total});

  @override
  Widget build(BuildContext context) {
    debugPrint('BooksScreen build');

    return Scaffold(
      appBar: AppBar(
        actions: [
          CartBadge(count: cart.length, total: total),
        ],
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          debugPrint('row ${books[index].title}');

          return ListTile(
              title: Text(books[index].title),
              subtitle: Text(books[index].author),
              trailing: cart.contains(books[index])
                  ? Text('Added') :
              OutlinedButton(
                onPressed: () {
                  onAdd(books[index]);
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