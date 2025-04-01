import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../theme/theme_controller.dart';
import '../../utils/text_styles.dart';

class TermsOfUse extends StatelessWidget {
  const TermsOfUse({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.put(ThemeController());
    final bool isDark = themeController.currentTheme == darkTheme;
    var isLight = themeController.currentTheme == lightTheme;
    var isMidnight = themeController.currentTheme == midnightTheme;
    var isAmerica = themeController.currentTheme == americaTheme;
    var isOcean = themeController.currentTheme == oceanTheme;
    var isWolverine = themeController.currentTheme == wolverineTheme;
    var isSpartan = themeController.currentTheme == spartanTheme;

    return Scaffold(
      backgroundColor: bgGreyColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: CupertinoColors.black,
        iconTheme: IconThemeData(
            color: isWolverine
                ? wolverineYellow
                : isDark ||
                        isMidnight ||
                        isAmerica ||
                        isOcean ||
                        isSpartan ||
                        isLight
                    ? Colors.white
                    : Colors.black),
        title: Text(
          'Terms Of Use',
          style: titleMediumText(context).copyWith(
        
            color: isWolverine
                ? wolverineYellow
                : isDark ||
                        isMidnight ||
                        isAmerica ||
                        isOcean ||
                        isSpartan ||
                        isLight
                    ? Colors.white
                    : Colors.black,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 18.0.r),
          child: ListView(
            children: [
              SizedBox(height: 20.h),
              const Heading('1. Acceptance of Terms'),
              SizedBox(height: 10.h),
              const Body(
                  'By accessing or using the ason website or mobile app, you agree to be bound by these Terms of Use and our Privacy Policy.'),
              SizedBox(height: 20.h),
              const Heading('2. User Conduct'),
              SizedBox(height: 10.h),
              const Body(
                  'You agree to use ason only for lawful purposes and in compliance with all applicable laws and regulations. You must not use our services to create, store, or share any content that is illegal, harmful, or infringes upon the rights of others.'),
              SizedBox(height: 20.h),
              const Heading('3. Intellectual Property'),
              SizedBox(height: 10.h),
              const Body(
                  'Ason and its original content, features, and functionality are owned by us and are protected by international copyright, trademark, patent, trade secret, and other intellectual property or proprietary rights laws.'),
              SizedBox(height: 20.h),
              const Heading('4. Disclaimer of Warranties'),
              SizedBox(height: 10.h),
              const Body(
                  'Ason is provided on an "as is" and "as available" basis. We do not guarantee that our services will be uninterrupted, error-free, or completely secure.'),
              SizedBox(height: 20.h),
              const Heading('5. Limitation of Liability'),
              SizedBox(height: 10.h),
              const Body(
                  'To the fullest extent permitted by law, ason shall not be liable for any indirect, incidental, special, consequential, or punitive damages arising out of or relating to your use of our services.'),
              SizedBox(height: 20.h),
              const Heading('6. Termination'),
              const Body(
                  'We reserve the right to terminate or suspend your access to ason at any time and without prior notice if we believe you have violated these Terms of Use.'),
              SizedBox(height: 20.h),
              const Heading('7. Governing Law'),
              SizedBox(height: 10.h),
              const Body(
                  'These Terms of Use shall be governed by and construed in accordance with the laws of Oakland County, Michigan.'),
              SizedBox(height: 20.h),
              const Body(
                  'By using ason, you acknowledge that you have read, understood, and agree to be bound by these Terms of Use.'),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}

class Heading extends StatelessWidget {
  final String head;
  const Heading(
    this.head, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.put(ThemeController());
    final bool isDark = themeController.currentTheme == darkTheme;
    var isMidnight = themeController.currentTheme == midnightTheme;
    return Text(
      head,
      style: boldText.copyWith(
        color: isDark || isMidnight ? Colors.white : Colors.black,
      ),
    );
  }
}

class Body extends StatelessWidget {
  final String body;
  const Body(this.body, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.put(ThemeController());
    final bool isDark = themeController.currentTheme == darkTheme;
    var isMidnight = themeController.currentTheme == midnightTheme;
    return Text(
      body,
      style: normalText.copyWith(
        color: isDark || isMidnight ? Colors.white : Colors.black,
      ),
    );
  }
}
