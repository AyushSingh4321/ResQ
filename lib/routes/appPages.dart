import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:testnew/routes/appRoutes.dart';
import 'package:testnew/modules/splash/bindings/splashBinding.dart';
import 'package:testnew/modules/splash/views/splashScreen.dart';
import 'package:testnew/modules/home/views/homeScreen.dart';
import 'package:testnew/modules/home/bindings/homeBinding.dart';

class AppPages {
  static const initial = AppRoutes.splash;
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const Splashscreen(),
      binding: Splashbinding(),
    ),
    // GetPage(
    //   name: AppRoutes.auth,
    //   page: () => AuthScreen(),
    //   binding: Authbinding(),
    // ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: Homebinding(),
    ),
  ];
}
