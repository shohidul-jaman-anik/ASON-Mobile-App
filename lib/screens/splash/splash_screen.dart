import 'package:ason/screens/home/home_screen.dart';
import 'package:ason/screens/onboard/onboarding_screen.dart';
import 'package:ason/utils/pallet.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:ason/utils/di.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/theme_controller.dart';
import '../auth/controller/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  final SharedPreferences prefs = Get.find();

  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLogged = true;

  @override
  void initState() {
    di.init();
    _middleware();
    super.initState();
  }

  _middleware() {
    Future.delayed(
      const Duration(seconds: 2),
      () {
        if (widget.prefs.getString('token') != null) {
          Get.to(() => HomeScreen());
        } else {
          Get.to(() => OnboardingScreen());
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: ThemeController(),
        builder: (controller) {
          var isDark = widget.prefs.getInt('theme') == 1;
          if (kDebugMode) {
            print("controller.currentTheme == darkTheme");
          }
          if (kDebugMode) {
            print(controller.currentTheme == darkTheme);
          }
          return Scaffold(
            body: Container(
              color: isDark ? blackColor : whiteColor,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      flex: 2,
                      child: Image.asset(
                        'assets/images/ason_logo.png',
                        height: 70.h,
                        color: Colors.black,
                        scale: 0.8,
                      ),
                    ),
                    Expanded(
                        flex: 1,
                        child: Center(
                          child: CircularProgressIndicator.adaptive(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              isDark ? whiteColor : blackColor,
                            ),
                          ),
                        ))
                  ],
                ),
              ),
            ),
          );
        });
  }
}
