import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final messageController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          'Kontak Kami',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Ikon header dengan efek gradien
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: const Icon(
                Icons.support_agent_rounded,
                size: 80,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Hubungi Kami',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Kami siap membantu dan menjawab pertanyaan Anda.',
              style: TextStyle(color: Colors.grey[700], fontSize: 15),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // Info kontak
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 2,
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.location_on_rounded, color: Colors.teal),
                    title:
                        Text('Jl. Raya Mayjend No. 123, Purbalingga, Indonesia'),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.phone_rounded, color: Colors.teal),
                    title: Text('+62 812 3456 7890'),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.email_rounded, color: Colors.teal),
                    title: Text('umkmlokal@gmail.com'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Form kirim pesan
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Kirim Pesan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal.shade800,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Input Nama
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Nama Anda',
                prefixIcon: const Icon(Icons.person_outline_rounded),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Input Pesan
            TextField(
              controller: messageController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Pesan Anda',
                prefixIcon: const Icon(Icons.message_outlined),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol Kirim
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  if (nameController.text.isEmpty ||
                      messageController.text.isEmpty) {
                    Get.snackbar(
                      'Gagal',
                      'Mohon isi nama dan pesan terlebih dahulu.',
                      backgroundColor: Colors.red.shade100,
                      colorText: Colors.red.shade900,
                      snackPosition: SnackPosition.BOTTOM,
                      icon: const Icon(Icons.error_outline, color: Colors.red),
                      margin: const EdgeInsets.all(16),
                    );
                    return;
                  }

                  Get.snackbar(
                    'Terkirim!',
                    'Pesan dari ${nameController.text} berhasil dikirim 🎉',
                    backgroundColor: Colors.teal.shade100,
                    colorText: Colors.teal.shade900,
                    snackPosition: SnackPosition.BOTTOM,
                    icon: const Icon(Icons.check_circle, color: Colors.teal),
                    margin: const EdgeInsets.all(16),
                  );

                  nameController.clear();
                  messageController.clear();
                },
                icon: const Icon(Icons.send_rounded),
                label: const Text('Kirim'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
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
