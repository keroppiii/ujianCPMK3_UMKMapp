import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text(
          'Tentang Kami',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo UMKM Lokal
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.teal.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: const Icon(
                Icons.storefront_rounded,
                color: Colors.white,
                size: 80,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'UMKM Lokal',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              'UMKM Lokal adalah platform yang mendukung dan mempromosikan produk-produk asli Indonesia. '
              'Kami membantu pelaku UMKM untuk memperluas jangkauan pasar dan membangun brand yang kuat di era digital.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 25),

            // Misi Kami Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Misi Kami',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.teal.shade800,
                ),
              ),
            ),
            const SizedBox(height: 10),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 2,
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.campaign_rounded, color: Colors.teal),
                    title: Text('Membantu promosi produk lokal.'),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.trending_up_rounded, color: Colors.teal),
                    title: Text('Meningkatkan daya saing UMKM di era digital.'),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.handshake_rounded, color: Colors.teal),
                    title: Text('Mendorong pertumbuhan ekonomi daerah.'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Footer
            Text(
              '© 2025 UMKM Lokal\nBersama Membangun Ekonomi Indonesia',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
