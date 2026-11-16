import 'package:flutter/material.dart';
import 'books_screen.dart';
import 'cart_screen.dart';
import 'models/cart.dart';
import 'package:provider/provider.dart';

void main() => runApp(ChangeNotifierProvider(create: (_) => Cart(), child: const Shell()));

class Shell extends StatelessWidget{
  const Shell({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData( colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange), ),
    routes: {
      '/': (_) => BooksScreen(),
      '/cart': (_) => CartScreen(),
    },
  );
}