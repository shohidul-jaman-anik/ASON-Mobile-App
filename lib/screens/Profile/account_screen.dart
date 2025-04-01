import 'package:ason/screens/Profile/verify_delete_account.dart';
import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/theme_controller.dart';
import '../../theme/theme_screen.dart';
import '../../utils/common_utils.dart';
import '../../utils/constants.dart';
import '../../utils/text_styles.dart';
import '../ContactUs/view/contactus_screen.dart';
import '../auth/controller/auth_controller.dart';
import '../model/model.dart';
import '../terms_privacy/privacy_policy.dart';
import '../terms_privacy/terms_of_use.dart';

class AccountScreen extends StatefulWidget {
  final SharedPreferences pref;

  const AccountScreen({super.key, required this.pref});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String? value = '7 days ';

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: ThemeController(),
        builder: (controller) {
          var isLight = controller.currentTheme == lightTheme;
          var isDark = controller.currentTheme == darkTheme;
          var isMidnight = controller.currentTheme == midnightTheme;
          var isAmerica = controller.currentTheme == americaTheme;
          var isNeutral = controller.currentTheme == neutralTheme;
          var isOcean = controller.currentTheme == oceanTheme;
          var isWolverine = controller.currentTheme == wolverineTheme;
          var isSpartan = controller.currentTheme == spartanTheme;

          return Scaffold(
            backgroundColor: bgGreyColor,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: CupertinoColors.black,
              title: Text(
                'Account',

                style: titleMediumText(context).copyWith(color: Colors.white),
                // style: boldText.copyWith(
                //   fontSize: 18.sp,
                //   color: isWolverine
                //       ? wolverineYellow
                //       : isDark ||
                //               isMidnight ||
                //               isAmerica ||
                //               isOcean ||
                //               isSpartan
                //           ? Colors.white
                //           : isLight
                //               ? Colors.white
                //               : Colors.black,
                // ),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.0.r),
                child: Column(
                  children: [
                    // reuseableContainer(
                    //   () {
                    //     Get.to(() => const ThemeScreen());
                    //   },
                    //   'Theme',
                    //   true,
                    // ),
                    // space1,
                    // reuseableContainer(
                    //   () async {
                    //     final InAppReview inAppReview = InAppReview.instance;
                    //     if (await inAppReview.isAvailable()) {
                    //       inAppReview.requestReview();
                    //     }
                    //   },
                    //   'Rate Us',
                    //   true,
                    // ),
                    // space1,
                    reuseableContainer(
                          () {
                        Share.share(
                            'https://apps.apple.com/app/inso-a-i/id6503697907',
                            subject: 'INSO A.I.');
                      },
                      'Invite Friends',
                      true,
                    ),
                    space1,
                    reuseableContainer(
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ContactUsScreen(),),
                        );
                      },
                      'Contact Us',
                      true,
                    ),
                    space1,
                    reuseableContainer(
                      () {
                        Get.to(() => const PrivacyPolicy());
                      },
                      'Privacy Policy',
                      true,
                    ),
                    space1,
                    reuseableContainer(
                      () {
                        Get.to(() => const TermsOfUse());
                      },
                      'Terms of Use',
                      true,
                    ),
                    space1,
                    reuseableContainer(
                      () {
                        showActionDialog(
                            "Delete Account",
                            "Are you sure you want\n to delete your account?",
                            "Delete",
                            context,
                            isDark,
                            isMidnight,
                            isAmerica,
                            isNeutral,
                            isOcean,
                            isWolverine,
                            isSpartan,
                            true, () {
                          Get.to(() => VerifyDeleteAccount());
                        });
                      },
                      'Delete Account',
                      false,
                    ),
                    space1,
                    reuseableContainer(
                      () {
                        showActionDialog(
                            "Logout",
                            "Are you sure you want to logout?",
                            "Logout",
                            context,
                            isDark,
                            isMidnight,
                            isAmerica,
                            isNeutral,
                            isOcean,
                            isWolverine,
                            isSpartan,
                            true, () {
                          controller.toggleTheme(0);
                          Get.find<AuthController>().logout();
                        });
                      },
                      'Logout',
                      false,
                    ),
                    space1,
                    SizedBox(height: 75.h,),
                    Image.asset('assets/images/ason_logo.png',color: Colors.black,height: 60,),

                  ],
                ),
              ),
            ),
          );
        });
  }
}

Widget reuseableContainer(
    void Function()? onTap, String title, bool isWithIcon) {
  final themeController = Get.find<ThemeController>();
  var isDark = themeController.currentTheme == darkTheme;
  var isMidnight = themeController.currentTheme == midnightTheme;
  var isNeutral = themeController.currentTheme == neutralTheme;
  var isOcean = themeController.currentTheme == oceanTheme;

  Color containerBgColor = isDark
      ? whiteColor
      : isMidnight
      ? midnightBoxColor
      : isNeutral
      ? neutralGreen
      : isOcean
      ? oceanLight
      : whiteColor;

  Color textColor = isDark || isMidnight ? Colors.white : Colors.black;
  return Container(
    decoration: BoxDecoration(
      color: containerBgColor,
      borderRadius: BorderRadius.circular(15.r),
    ),
    padding: EdgeInsets.all(5.r),
    child: ListTile(
      onTap: onTap,
      title: Text(
        title,
        style: semiboldText.copyWith(
          color: textColor,
        ),
      ),
      trailing: isWithIcon
          ? Icon(
        Icons.arrow_forward_ios,
        color: textColor,
        size: 17,
      )
          : const SizedBox.shrink(),
    ),
  );
}