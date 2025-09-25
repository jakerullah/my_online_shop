import 'package:get/get.dart';
import 'package:my_online_shop/app/ui/pages/bottom_navigation_bar/battom_navigation_bar.dart';
import 'package:my_online_shop/app/ui/pages/cart_page/cart_page.dart';
import 'package:my_online_shop/app/ui/pages/order_page/order_page.dart';
import 'package:my_online_shop/app/ui/pages/product_view/prduct_view_page.dart';
import '../bindings/home_binding.dart';
import '../ui/pages/home_page/home_page.dart';
import '../ui/pages/login_register_page/login_register_page.dart';
import '../ui/pages/search_screen/search_screen.dart';
import '../ui/pages/splash_screen/splash_screen.dart';
part 'app_routes.dart';

class AppPages {
  static final List<GetPage> routes = <GetPage>[
    GetPage(
      name: Routes.homePage,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.splashScreen,
      page: () => const SplashScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.loginRegisterPage,
      page: () => const LoginRegisterPage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.bottomNavigation,
      page: () => const BattomNavigationBar(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.productViewPage,
      page: () => PrductViewPage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.cartPage,
      page: () => CartPage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.orderPage,
      page: () => OrderPage(), // Assuming order page is similar to cart page
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.searchPage,
      page: () => SearchScreen(),
      binding: HomeBinding(),
    ),
  ];
}
