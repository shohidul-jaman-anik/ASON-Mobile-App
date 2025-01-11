import 'package:get/get.dart';

import '../screens/home/home_screen.dart';
import '../screens/onboard/onboarding_screen.dart';
import '../screens/splash/splash_screen.dart';

class RouteName {
  static const String splash = '/';

  static const String onboard = '/onboard-screen';

  static const String home = '/home-screen';
}

class AppRoutes {
  static final routes = [
    GetPage(name: RouteName.splash, page: () => SplashScreen()),
    GetPage(name: RouteName.home, page: () => HomeScreen()),
    GetPage(name: RouteName.onboard, page: () =>  OnboardingScreen())
  ];
}
