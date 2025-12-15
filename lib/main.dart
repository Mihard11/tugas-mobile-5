import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Halaman utama
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar HP',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

// Halaman pertama: daftar produk
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> products = const [
    {
      "name": "Samsung Galaxy S23",
      "image": "https://www.gsmarena.com/pics/samsung_galaxy_s23.jpg",
      "description":
          "HP flagship dari Samsung dengan kamera hebat dan performa tinggi.",
    },
    {
      "name": "iPhone 15",
      "image":
          "https://www.apple.com/v/iphone-15/f/images/overview/hero/iphone_15_hero__f1y3gqen9x6q_large_2x.jpg",
      "description":
          "Produk Apple terbaru dengan sistem iOS dan desain elegan.",
    },
    {
      "name": "Xiaomi 13 Pro",
      "image":
          "https://www.gizmochina.com/wp-content/uploads/2022/12/Xiaomi-13-Pro.jpg",
      "description":
          "HP dengan spesifikasi tinggi dan harga relatif terjangkau.",
    },
    {
      "name": "Oppo Find X6",
      "image": "https://fdn2.gsmarena.com/vv/pics/oppo/oppo-find-x6-pro-1.jpg",
      "description": "HP dengan kamera canggih dan layar AMOLED berkualitas.",
    },
    {
      "name": "Vivo X90 Pro",
      "image": "https://fdn2.gsmarena.com/vv/pics/vivo/vivo-x90-pro-1.jpg",
      "description": "Vivo flagship dengan performa tinggi dan kamera stabil.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar HP')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.network(
              product['image']!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(product['name']!),
            onTap: () {
              // Navigasi ke halaman detail dan kirim data
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    name: product['name']!,
                    image: product['image']!,
                    description: product['description']!,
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

// Halaman kedua: detail produk
class DetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String description;

  const DetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                image,
                width: 250,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(description, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
