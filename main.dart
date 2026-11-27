
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TokoPaedi',
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final List<Product> products = [
    Product('Laptop'),
    Product('PS 5 Suntikan'),
    Product('Kursi Pijat'),
    Product('AC'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tokopaedi'),
        backgroundColor: Colors.deepOrangeAccent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.nama),
            trailing: IconButton(
              onPressed: () {
                Provider.of<CartModel>(
                  context,
                  listen: false,
                ).add(product);
              },
              icon: const Icon(Icons.shopping_cart_checkout),
            ),
          );
        },
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang'),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Consumer<CartModel>(
        builder: (context, cart, child) {
          if (cart.totalItems == 0) {
            return const Center(
              child: Text('Tidak ada Produk'),
            );
          }

          return ListView.builder(
            itemCount: cart.totalItems,
            itemBuilder: (context, index) {
              final product = cart.items[index];

              return ListTile(
                title: Text(product.nama),
                trailing: TextButton(
                  onPressed: () {
                    cart.remove(product);
                  },
                  child: const Text(
                    'Hapus',
                    style: TextStyle(
                      color: Colors.red,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
