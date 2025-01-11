import 'package:ason/screens/splash/splash_screen.dart';
import 'package:ason/theme/theme_controller.dart';
import 'package:ason/utils/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ason/utils/di.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  SharedPreferences prefs = await SharedPreferences.getInstance();
   Get.put(
      ThemeController());

  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp({super.key, required this.prefs});
  @override
  Widget build(BuildContext context) {
    var contr = Get.put(ThemeController());
    contr.toggleTheme(prefs.getInt('theme') ?? 0);
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: const Size(390, 850),
      splitScreenMode: true,
      builder: (_, child) {
        return Obx(() {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: '/onboard-screen',
            getPages: AppRoutes.routes,
            title: 'ASON',
            theme: contr.currentTheme,
            home: SplashScreen(),
          );
        });
      },
    );
  }
}
