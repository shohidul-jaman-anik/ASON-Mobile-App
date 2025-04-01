import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../theme/theme_controller.dart';
import '../../utils/text_styles.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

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
          'Privacy Policy',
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
          padding: EdgeInsets.symmetric(horizontal: 18.0.r),
          child: ListView(
            children: [
              SizedBox(height: 20.h),
              const Body(
                  'At ason, we are committed to protecting your privacy and ensuring the security of your personal information. This Privacy Policy outlines how we collect, use, and safeguard the data you provide when using our website and mobile app.'),
              SizedBox(height: 20.h),
              const Heading('1. Information We Collect'),
              SizedBox(height: 10.h),
              const Body(
                  '• Registration Information: When you create an account with ason, we collect your email address and a password of your choice.'),
              SizedBox(height: 10.h),
              const Body(
                  '• User Interactions: We may store the conversations you have with our AI to improve our services and provide a better user experience. However, all conversations are encrypted end-to-end, and only you have access to the content. We cannot read your messages.'),
              SizedBox(height: 20.h),
              const Heading('2. How We Use Your Information'),
              SizedBox(height: 10.h),
              const Body(
                  '• Account Creation: We use your email address and password to create and maintain your ason account, allowing you to securely access our services.'),
              SizedBox(height: 10.h),
              const Body(
                  '• Communication: We may use your email address to send you important updates, notifications, and promotional messages related to ason. You can opt-out of receiving promotional emails at any time.'),
              SizedBox(height: 20.h),
              const Heading('3. Data Security'),
              SizedBox(height: 10.h),
              const Body(
                  '• Encryption: All data transmitted between your device and our servers is encrypted end-to-end using industry-standard encryption protocols.'),
              SizedBox(height: 10.h),
              const Body(
                  '• Secure Storage: We store your personal information on private and secure servers and implement strict access controls to prevent unauthorized access.'),
              SizedBox(height: 10.h),
              const Body(
                  '• No Third-Party Access: We do not share your personal information with any third parties, except when required by law or to comply with legal processes.'),
              SizedBox(height: 20.h),
              const Heading('4. Your Rights'),
              SizedBox(height: 10.h),
              const Body(
                  '• Access and Rectification: You have the right to access and update your personal information at any time by logging into your ason account.'),
              SizedBox(height: 10.h),
              const Body(
                  '• Data Deletion: You may request the deletion of your personal information and account by contacting our support team.'),
              SizedBox(height: 20.h),
              const Heading('5. Changes to the Privacy Policy'),
              SizedBox(height: 10.h),
              const Body(
                  '• We may update this Privacy Policy from time to time. We will notify you of any significant changes via email or through our website and mobile app.'),
              SizedBox(height: 20.h),
              const Body(
                  'By using ason, you consent to the collection and use of your personal information as described in this Privacy Policy.'),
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
