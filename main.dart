import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Adaptive Shopping Cart',
      theme: ThemeData.dark(),
      home: const CartPage(),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // Data produk dummy
  static const List<Map<String, dynamic>> products = [
    {
      "name": "Kopi Arabika",
      "price": 12,
      "image":
      "https://images.unsplash.com/photo-1509042239860-f550ce710b93",
    },
    {
      "name": "Kopi Latte",
      "price": 10,
      "image":
      "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085",
    },
    {
      "name": "Kopi Cappuccino",
      "price": 15,
      "image":
      "https://images.unsplash.com/photo-1511920170033-f8396924c348",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping Cart"),
        centerTitle: true,
      ),

      // SafeArea agar aman dari notch HP
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {

            // Mengecek ukuran layar
            if (constraints.maxWidth > 600) {

              // Layout Tablet
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [

                    // Bagian daftar produk
                    Expanded(
                      flex: 2,
                      child: ProductList(products: products),
                    ),

                    const SizedBox(width: 16),

                    // Bagian checkout
                    Expanded(
                      flex: 1,
                      child: CheckoutSection(products: products),
                    ),
                  ],
                ),
              );
            } else {

              // Layout Mobile
              return Column(
                children: [

                  // Daftar produk
                  Expanded(
                    child: ProductList(products: products),
                  ),

                  // Checkout di bawah
                  CheckoutSection(products: products),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}

class ProductList extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const ProductList({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {

        final product = products[index];

        return Card(
          margin: const EdgeInsets.all(10),

          child: ListTile(

            // Gambar produk
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),

              child: Image.network(
                product["image"],
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),

            // Nama produk
            title: Text(product["name"]),

            // Harga produk
            subtitle: Text(
              "\$${product["price"]}",
            ),

            // Tombol tambah
            trailing: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_circle),
            ),
          ),
        );
      },
    );
  }
}

class CheckoutSection extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const CheckoutSection({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {

    // Menghitung total harga
    int total = 0;

    for (var item in products) {
      total += item["price"] as int;
    }

    return Container(
      height: double.infinity,
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.blueGrey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Judul checkout
          const Text(
            "Checkout",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Total harga
          Text(
            "Total: \$$total",
            style: const TextStyle(
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 15),

          // Tombol checkout
          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {},

              child: const Text(
                "Checkout",
              ),
            ),
          ),
        ],
      ),
    );
  }
}