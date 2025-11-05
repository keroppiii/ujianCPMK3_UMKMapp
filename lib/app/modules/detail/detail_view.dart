import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailView extends StatelessWidget {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Get.arguments ?? {};

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        elevation: 2,
        centerTitle: true,
        title: Text(
          product['name'] ?? 'Detail Produk',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                product['image'] ?? 'https://via.placeholder.com/400x250?text=No+Image',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: Colors.grey[200],
                  child: const Icon(Icons.image_not_supported,
                      size: 80, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Nama Produk
            Text(
              product['name'] ?? 'Nama tidak tersedia',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),

            const SizedBox(height: 8),

            // Harga Produk
            Row(
              children: [
                const Icon(Icons.attach_money, color: Colors.orangeAccent),
                const SizedBox(width: 4),
                Text(
                  product['price'] ?? 'Harga tidak tersedia',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Deskripsi Produk
            const Text(
              'Deskripsi Produk',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product['description'] ??
                  'Belum ada deskripsi untuk produk ini.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey[800],
              ),
            ),

            const SizedBox(height: 30),

            // Tombol Beli Sekarang
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.snackbar(
                    'Pembelian Berhasil',
                    'Kamu memilih ${product['name'] ?? 'produk ini'}',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.teal.shade100,
                    colorText: Colors.teal.shade900,
                    icon: const Icon(Icons.check_circle, color: Colors.teal),
                    margin: const EdgeInsets.all(16),
                  );
                },
                icon: const Icon(Icons.shopping_bag_rounded),
                label: const Text('Beli Sekarang'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
