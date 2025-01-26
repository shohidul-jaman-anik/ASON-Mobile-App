import 'package:ason/screens/auth/controller/auth_controller.dart';
import 'package:ason/utils/pallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/theme_controller.dart';
import '../Chat/controller/chat_controller.dart';
import '../Chat/views/chat_screen.dart';
import '../Profile/account_screen.dart';
import '../favorites/favorite_page.dart';
import '../history/controller/history_controller.dart';
import '../history/history_screen.dart';
import 'nav_bar/gbutton.dart';
import 'nav_bar/gnav.dart';

class HomeController extends GetxController {
  var currentIndex = 0.obs;

  HistoryController historyController = Get.put(HistoryController());
  ChatController chatController = Get.put(ChatController());
  void changeTab(int index) {
    currentIndex.value = index; // Assuming the history tab is at index 1
    // if (chatController.isAiTyping.value) {
    //   historyController.fetchLlamaHistory();
    //   historyController.fetchGemmaHistory();
    // }
  }
}

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SharedPreferences prefs = Get.find();
  final HomeController controller = Get.put(HomeController());
  final ThemeController c = Get.put(ThemeController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        c.toggleTheme(prefs.getInt('theme') ?? 0);
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: ThemeController(),
        builder: (c) {
          var isDark = c.currentTheme == darkTheme;
          var isMidnight = c.currentTheme == midnightTheme;
          var isAmerica = c.currentTheme == americaTheme;
          var isNeutral = c.currentTheme == neutralTheme;
          var isOcean = c.currentTheme == oceanTheme;
          var isWolverine = c.currentTheme == wolverineTheme;

          return Scaffold(
            backgroundColor: bgGreyColor,
            body: Obx(() => IndexedStack(
                  index: controller.currentIndex.value,
                  children: [
                    // ignore: deprecated_member_use
                    WillPopScope(
                        onWillPop: () async {
                          return false; // Prevent back navigation
                        },
                        child: const ChatScreen()),
                    const HistoryScreen(),
                    const FavoritePage(),
                    AccountScreen(
                      pref: prefs,
                    ),
                  ],
                )),
            bottomNavigationBar: Container(
              width: 1.sw,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: isWolverine
                    ? wolverineBlue
                    : isDark
                        ? const Color(0xFF201F1F)
                        : isMidnight
                            ? midnightBottomColor
                            : isAmerica
                                ? americaBlue
                                : isNeutral
                                    ? neutralOrange
                                    : isOcean
                                        ? oceanPurple
                                        : Colors.black,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20.r,
                    color: Colors.black.withOpacity(.1),
                  )
                ],
              ),
              child: SizedBox(
                height: 55.h,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.0.w,
                      ),
                      child: Obx(() {
                        if (controller.currentIndex.value == 1) {
                          controller.historyController.llamaChatHistory();
                        }
                        return GNav(
                          gap: controller.currentIndex.value == 2 ? 2 : 8,
                          activeColor: isMidnight ? Colors.white : Colors.black,
                          tabMargin: EdgeInsets.symmetric(vertical: 5.h),
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                          duration: const Duration(milliseconds: 400),
                          tabBackgroundColor: isMidnight ? midnightBoxColor : Colors.grey[100]!,
                          color: Colors.white,
                          tabs: [
                            GButton(
                              leading: Image.asset(
                                color: controller.currentIndex.value == 0
                                    ? isMidnight
                                        ? Colors.white
                                        : Colors.black
                                    : isNeutral
                                        ? Colors.black
                                        : isWolverine
                                            ? wolverineYellow
                                            : Colors.white,
                                "assets/images/Chat1.png",
                                height: 30.h,
                                width: 30.w,
                              ),
                              text: 'Chat',
                            ),
                            GButton(
                              leading: Image.asset(
                                "assets/images/history.png",
                                height: 30.h,
                                width: 30.w,
                                color: controller.currentIndex.value == 1
                                    ? isMidnight
                                        ? Colors.white
                                        : Colors.black
                                    : isNeutral
                                        ? Colors.black
                                        : isWolverine
                                            ? wolverineYellow
                                            : Colors.white,
                              ),
                              text: 'History',
                            ),
                            GButton(
                              leading: Image.asset(
                                "assets/images/heart_icon.png",
                                height: 30.h,
                                width: 30.w,
                                color: controller.currentIndex.value == 2
                                    ? isMidnight
                                        ? Colors.white
                                        : Colors.black
                                    : isNeutral
                                        ? Colors.black
                                        : isWolverine
                                            ? wolverineYellow
                                            : Colors.white,
                              ),
                              text: 'Favorites',
                            ),
                            GButton(
                              leading: Image.asset(
                                "assets/images/profile.png",
                                height: 25.0.h,
                                width: 25.w,
                                color: controller.currentIndex.value == 3
                                    ? isMidnight
                                        ? Colors.white
                                        : Colors.black
                                    : isNeutral
                                        ? Colors.black
                                        : isWolverine
                                            ? wolverineYellow
                                            : Colors.white,
                              ),
                              text: 'Account',
                            ),
                          ],
                          selectedIndex: controller.currentIndex.value,
                          onTabChange: (index) {
                            hideKeyboard(context);
                            controller.changeTab(index);
                            if (index == 1) {
                              // HistoryController historyController = Get.find();
                              historyController.fetchLlamaHistory();
                            }
                          },
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }

  void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }
}
