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
      home: ProductGridScreen(),
    );
  }
}

class ProductGridScreen extends StatelessWidget {
  // Data dummy SEKARANG DILENGKAPI DESKRIPSI
  final List<Map<String, dynamic>> productList = List.generate(
    10,
    (index) => {
      'id': index,
      'name': 'Produk ${index + 1}',
      'price': 'Rp ${100000 + (index * 50000)}',
      'icon': Icons.shopping_bag_outlined,
      // TAMBAHAN: Data deskripsi untuk popup
      'description':
          'Ini adalah deskripsi rinci untuk Produk ${index + 1}. Produk ini dibuat dengan bahan berkualitas tinggi dan cocok untuk kebutuhan sehari-hari Anda.',
    },
  );

  ProductGridScreen({super.key});

  // FUNGSI BARU: Untuk menampilkan popup (AlertDialog)
  void _showProductDetails(BuildContext context, Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(product['name']), // Judul popup = nama produk
          content: SingleChildScrollView(
            // Konten popup = deskripsi produk
            child: Text(product['description']),
          ),
          actions: [
            TextButton(
              child: const Text('Tutup'),
              onPressed: () {
                // Tombol untuk menutup popup
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        backgroundColor: Colors.blueAccent,
      ),
      backgroundColor: Colors.grey[100],
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 0.8,
        ),
        itemCount: productList.length,
        itemBuilder: (context, index) {
          final product = productList[index];

          return Card(
            elevation: 4.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              // DIPERBARUI: Aksi onTap sekarang memanggil fungsi _showProductDetails
              onTap: () {
                _showProductDetails(context, product);
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(product['icon'], size: 50.0, color: Colors.blueAccent),
                    const SizedBox(height: 10.0),
                    Text(
                      product['name'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5.0),
                    Text(
                      product['price'],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.green[700],
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
