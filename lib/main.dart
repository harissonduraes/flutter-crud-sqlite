import 'package:bolos/pages/compra_page.dart';
import 'package:bolos/pages/encomenda_page.dart';
import 'package:bolos/pages/venda_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doces da Amanda',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('Doces da Amanda'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.wallet)),
              Tab(icon: Icon(Icons.delivery_dining)),
              Tab(icon: Icon(Icons.shopping_cart)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [VendaPage(), EncomendaPage(), CompraPage()],
        ),
      ),
    );
  }
}
