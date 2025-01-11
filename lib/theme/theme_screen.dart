import 'package:ason/theme/theme_controller.dart';
import 'package:ason/utils/constants.dart';
import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../utils/text_styles.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  int theme = 0;

  SharedPreferences? prefs;
  initSharedPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  void initState() {
    initSharedPrefs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (prefs == null) {
      WidgetsBinding.instance.addPostFrameCallback((t) {
        initSharedPrefs();
      });
    }
    return GetBuilder(
      init: ThemeController(),
      builder: (controller) {
        var isLight = controller.currentTheme == lightTheme;

        bool isDark = controller.currentTheme == darkTheme;
        bool isMidnight = controller.currentTheme == midnightTheme;
        bool isAmerica = controller.currentTheme == americaTheme;
        bool isNeutral = controller.currentTheme == neutralTheme;
        bool isOcean = controller.currentTheme == oceanTheme;
        bool isWolverine = controller.currentTheme == wolverineTheme;
        bool isSpartan = controller.currentTheme == spartanTheme;
        theme = isDark
            ? 1
            : isMidnight
                ? 2
                : isAmerica
                    ? 3
                    : isNeutral
                        ? 4
                        : isOcean
                            ? 5
                            : isWolverine
                                ? 6
                                : isSpartan
                                    ? 7
                                    : 0;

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
              'Theme',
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
          body: Padding(
            padding:  EdgeInsets.all(18.0.r),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? whiteColor
                        : isMidnight
                            ? midnightBoxColor
                            : isAmerica
                                ? americaBlue
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : whiteColor,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  padding: const EdgeInsets.all(5),
                  child: ListTile(
                    onTap: () async {
                      setState(() {
                        theme = 0;
                      });
                      if (kDebugMode) {
                        print(theme);
                      }
                      controller.toggleTheme(theme);
                      if (prefs == null) {
                        initSharedPrefs();
                      } else {
                        await prefs!.setInt('theme', 0);
                      }
                    },
                    title: Text(
                      'Light',
                      style: boldText.copyWith(
                          color: isDark || isMidnight || isAmerica
                              ? Colors.white
                              : Colors.black),
                    ),
                    trailing: Icon(
                      theme == 0
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off_outlined,
                      color: isSpartan
                          ? spartanGreen
                          : isDark || isMidnight || isAmerica
                              ? Colors.white
                              : Colors.black,
                    ),
                  ),
                ),
                space1,
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? whiteColor
                        : isMidnight
                            ? midnightBoxColor
                            : isAmerica
                                ? americaBlue
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : whiteColor,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  padding: const EdgeInsets.all(5),
                  child: ListTile(
                    onTap: () async {
                      setState(() {
                        theme = 1;
                      });
                      controller.toggleTheme(theme);
                      if (prefs == null) {
                        initSharedPrefs();
                      } else {
                        await prefs!.setInt('theme', 1);
                      }
                    },
                    title: Text(
                      'Dark',
                      style: boldText.copyWith(
                          color: isDark || isMidnight || isAmerica
                              ? Colors.white
                              : Colors.black),
                    ),
                    trailing: Icon(
                      theme == 1
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off_outlined,
                      color: isSpartan
                          ? spartanGreen
                          : isDark || isMidnight || isAmerica
                              ? Colors.white
                              : Colors.black,
                    ),
                  ),
                ),
                // space2,
                // Container(
                //   decoration: BoxDecoration(
                //     color: isDark
                //         ? const Color(0xFF201F1F)
                //         : isMidnight
                //             ? midnightBoxColor
                //             : isAmerica
                //                 ? americaBlue
                //                 : isNeutral
                //                     ? neutralGreen
                //                     : isOcean
                //                         ? oceanLight
                //                         : const Color(0xffF7F7F7),
                //     borderRadius: BorderRadius.circular(15),
                //   ),
                //   padding: const EdgeInsets.all(5),
                //   child: Column(
                //     children: [
                //       ListTile(
                //         onTap: () async {
                //           setState(() {
                //             setState(() {
                //               theme = 3;
                //             });
                //           });
                //           controller.toggleTheme(theme);
                //           if (prefs == null) {
                //             initSharedPrefs();
                //           } else {
                //             await prefs!.setInt('theme', 3);
                //           }
                //         },
                //         title: Text(
                //           'America',
                //           style: boldText.copyWith(
                //               color: isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black),
                //         ),
                //         trailing: Icon(
                //           theme == 3
                //               ? Icons.radio_button_checked
                //               : Icons.radio_button_off_outlined,
                //           color: isSpartan
                //               ? spartanGreen
                //               : isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black,
                //         ),
                //       ),
                //       const Divider(),
                //       ListTile(
                //         onTap: () async {
                //           setState(() {
                //             setState(() {
                //               theme = 2;
                //             });
                //           });
                //           controller.toggleTheme(theme);
                //           if (prefs == null) {
                //             initSharedPrefs();
                //           } else {
                //             await prefs!.setInt('theme', 2);
                //           }
                //         },
                //         title: Text(
                //           'Midnight',
                //           style: boldText.copyWith(
                //               color: isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black),
                //         ),
                //         trailing: Icon(
                //           theme == 2
                //               ? Icons.radio_button_checked
                //               : Icons.radio_button_off_outlined,
                //           color: isSpartan
                //               ? spartanGreen
                //               : isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black,
                //         ),
                //       ),
                //       const Divider(),
                //       ListTile(
                //         onTap: () async {
                //           setState(() {
                //             setState(() {
                //               theme = 4;
                //             });
                //           });
                //           controller.toggleTheme(theme);
                //           if (prefs == null) {
                //             initSharedPrefs();
                //           } else {
                //             await prefs!.setInt('theme', 4);
                //           }
                //         },
                //         title: Text(
                //           'Neutral',
                //           style: boldText.copyWith(
                //               color: isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black),
                //         ),
                //         trailing: Icon(
                //           theme == 4
                //               ? Icons.radio_button_checked
                //               : Icons.radio_button_off_outlined,
                //           color: isSpartan
                //               ? spartanGreen
                //               : isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black,
                //         ),
                //       ),
                //       const Divider(),
                //       ListTile(
                //         onTap: () async {
                //           setState(() {
                //             setState(() {
                //               theme = 5;
                //             });
                //           });
                //           controller.toggleTheme(theme);
                //           if (prefs == null) {
                //             initSharedPrefs();
                //           } else {
                //             await prefs!.setInt('theme', 5);
                //           }
                //         },
                //         title: Text(
                //           'Ocean',
                //           style: boldText.copyWith(
                //               color: isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black),
                //         ),
                //         trailing: Icon(
                //           theme == 5
                //               ? Icons.radio_button_checked
                //               : Icons.radio_button_off_outlined,
                //           color: isSpartan
                //               ? spartanGreen
                //               : isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black,
                //         ),
                //       ),
                //       const Divider(),
                //       ListTile(
                //         onTap: () async {
                //           setState(() {
                //             setState(() {
                //               theme = 7;
                //             });
                //           });
                //           controller.toggleTheme(theme);
                //           if (prefs == null) {
                //             initSharedPrefs();
                //           } else {
                //             await prefs!.setInt('theme', 7);
                //           }
                //         },
                //         title: Text(
                //           'Spartan',
                //           style: boldText.copyWith(
                //               color: isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black),
                //         ),
                //         trailing: Icon(
                //           theme == 7
                //               ? Icons.radio_button_checked
                //               : Icons.radio_button_off_outlined,
                //           color: isSpartan
                //               ? spartanGreen
                //               : isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black,
                //         ),
                //       ),
                //       const Divider(),
                //       ListTile(
                //         onTap: () async {
                //           setState(() {
                //             setState(() {
                //               theme = 6;
                //             });
                //           });
                //           controller.toggleTheme(theme);
                //           if (prefs == null) {
                //             initSharedPrefs();
                //           } else {
                //             await prefs!.setInt('theme', 6);
                //           }
                //         },
                //         title: Text(
                //           'Wolverine',
                //           style: boldText.copyWith(
                //               color: isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black),
                //         ),
                //         trailing: Icon(
                //           theme == 6
                //               ? Icons.radio_button_checked
                //               : Icons.radio_button_off_outlined,
                //           color: isSpartan
                //               ? spartanGreen
                //               : isDark || isMidnight || isAmerica
                //                   ? Colors.white
                //                   : Colors.black,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
