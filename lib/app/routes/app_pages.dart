import 'package:get/get.dart';
import '../modules/home/home_view.dart';
import '../modules/detail/detail_view.dart';
import '../modules/testimoni/testimoni_view.dart';
import '../modules/about/about_view.dart';
import '../modules/contact/contact_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.home;

  static final routes = [
    GetPage(
      name: Routes.home,
      page: () => HomeView(),
    ),
    GetPage(
      name: Routes.detail,
      page: () => DetailView(),
    ),
    GetPage(
      name: Routes.testimoni,
      page: () => TestimoniView(),
    ),
    GetPage(
      name: Routes.about,
      page: () => AboutView(),
    ),
    GetPage(
      name: Routes.contact,
      page: () => ContactView(),
    ),
  ];
}