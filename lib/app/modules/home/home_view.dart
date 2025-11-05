import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../../routes/app_pages.dart';
import 'widgets/product_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text(
          'UMKM Lokal',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_rounded),
            onPressed: () {
              Get.snackbar(
                'Keranjang',
                'Fitur keranjang akan tersedia segera 🛍️',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.teal.shade100,
                colorText: Colors.teal.shade900,
              );
            },
          ),
        ],
      ),

      // Drawer (menu samping)
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.storefront_rounded,
                    color: Colors.teal, size: 40),
              ),
              accountName: const Text('UMKM Lokal'),
              accountEmail: const Text('umkmlokal@gmail.com'),
            ),
            _buildDrawerItem(
              icon: Icons.home_rounded,
              title: 'Beranda',
              onTap: () => Get.offAllNamed(Routes.home),
            ),
            _buildDrawerItem(
              icon: Icons.info_outline_rounded,
              title: 'Tentang Kami',
              onTap: () => Get.toNamed(Routes.about),
            ),
            _buildDrawerItem(
              icon: Icons.reviews_rounded,
              title: 'Testimoni',
              onTap: () => Get.toNamed(Routes.testimoni),
            ),
            _buildDrawerItem(
              icon: Icons.support_agent_rounded,
              title: 'Kontak',
              onTap: () => Get.toNamed(Routes.contact),
            ),
          ],
        ),
      ),

      // Konten utama: Grid produk
      body: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: controller.products.isEmpty
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.teal),
                )
              : GridView.builder(
                  itemCount: controller.products.length,
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300,
                    childAspectRatio: 3 / 4,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final product = controller.products[index];
                    return Hero(
                      tag: 'product_${product['id']}',
                      child: ProductCard(product: product),
                    );
                  },
                ),
        );
      }),
    );
  }

  // 🔹 Helper widget untuk Drawer Item agar konsisten tampilannya
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
    );
  }
}
