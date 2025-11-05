import 'package:get/get.dart';

class HomeController extends GetxController {
  var products = [
    {
      "name": "Kopi Nusantara",
      "image": "assets/images/kopi.jpg",
      "price": "Rp 25.000",
      "description": "Kopi robusta pilihan dengan aroma khas Nusantara."
    },
    {
      "name": "Keripik Tempe",
      "image": "assets/images/keripik tempe.jpg",
      "price": "Rp 15.000",
      "description": "Camilan renyah sehat, cocok untuk semua usia."
    },
    {
      "name": "Batik Lokal",
      "image": "assets/images/batik lokal.jpg",
      "price": "Rp 120.000",
      "description": "Kain batik tulis asli buatan pengrajin lokal."
    },
    {
      "name": "Sambal Cibiuk",
      "image": "assets/images/sambal cibiuk.jpg",
      "price": "Rp 20.000",
      "description": "Sambal khas Garut dengan rasa pedas dan segar."
    },
  ].obs;
}
