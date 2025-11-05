import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TestimoniView extends StatelessWidget {
  const TestimoniView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> testimonials = [
      {
        "name": "Raia Digna",
        "comment": "Produk berkualitas, harga terjangkau!",
        "rating": 5,
      },
      {
        "name": "Aisyah Syifa",
        "comment": "Pengiriman cepat, penjualnya ramah!",
        "rating": 4,
      },
      {
        "name": "M. Edwi",
        "comment": "Rasa sambalnya mantap banget 🔥",
        "rating": 5,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text(
          'Testimoni Pelanggan',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView.builder(
        itemCount: testimonials.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final item = testimonials[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar bulat dengan inisial
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.teal.shade400,
                    child: Text(
                      item['name'][0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Isi testimoni
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nama pelanggan
                        Text(
                          item['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // Komentar pelanggan
                        Text(
                          item['comment'],
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey[800],
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Rating bintang
                        Row(
                          children: List.generate(
                            5,
                            (i) => Icon(
                              i < item['rating']
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              color: Colors.orangeAccent,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.snackbar(
            'Terima kasih!',
            'Kami menghargai setiap ulasan yang kamu berikan 😊',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.teal.shade100,
            colorText: Colors.teal.shade900,
            icon: const Icon(Icons.favorite, color: Colors.teal),
            margin: const EdgeInsets.all(16),
          );
        },
        backgroundColor: Colors.teal,
        icon: const Icon(Icons.add_comment_rounded),
        label: const Text('Tambah Testimoni'),
      ),
    );
  }
}
