import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../theme/theme_controller.dart';
import '../utils/text_styles.dart';

class AgentsScreen extends StatefulWidget {
  const AgentsScreen({super.key});

  @override
  State<AgentsScreen> createState() => _AgentsScreenState();
}

class _AgentsScreenState extends State<AgentsScreen> {
  int theme = 0;
  SharedPreferences? prefs;
  String selectedModel = 'Agent 1';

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

        return Scaffold(
          appBar: AppBar(
            backgroundColor: CupertinoColors.black,
            iconTheme: IconThemeData(
              color: isWolverine
                  ? wolverineYellow
                  : (isDark || isMidnight || isAmerica || isOcean || isSpartan || isLight)
                      ? Colors.white
                      : Colors.black,
            ),
            title: Text(
              'Agents',
              style: titleMediumText(context).copyWith(
             
                color: isWolverine
                    ? wolverineYellow
                    : (isDark || isMidnight || isAmerica || isOcean || isSpartan || isLight)
                        ? Colors.white
                        : Colors.black,
              ),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.all(18.0.w),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF201F1F)
                        : isMidnight
                            ? midnightBoxColor
                            : isAmerica
                                ? americaBlue
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanLight
                                        : const Color(0xffF7F7F7),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  padding: EdgeInsets.all(5.r),
                  child: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          setState(() {
                            selectedModel = 'Agent 1';
                          });
                        },
                        title: Text(
                          'Agent 1',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Agent 1'
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off_outlined,
                          color: isSpartan
                              ? spartanGreen
                              : isDark || isMidnight || isAmerica
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        onTap: () {
                          setState(() {
                            selectedModel = 'Agent 2';
                          });
                        },
                        title: Text(
                          'Agent 2',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Agent 2'
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off_outlined,
                          color: isSpartan
                              ? spartanGreen
                              : isDark || isMidnight || isAmerica
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        onTap: () {
                          setState(() {
                            selectedModel = 'Agent 3';
                          });
                        },
                        title: Text(
                          'Agent 3',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Agent 3'
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off_outlined,
                          color: isSpartan
                              ? spartanGreen
                              : isDark || isMidnight || isAmerica
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),

                      const Divider(),
                      ListTile(
                        onTap: () {
                          setState(() {
                            selectedModel = 'Agent 4';
                          });
                        },
                        title: Text(
                          'Agent 4',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Agent 4'
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off_outlined,
                          color: isSpartan
                              ? spartanGreen
                              : isDark || isMidnight || isAmerica
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        onTap: () {
                          setState(() {
                            selectedModel = 'Agent 5';
                          });
                        },
                        title: Text(
                          'Agent 5',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Agent 5'
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off_outlined,
                          color: isSpartan
                              ? spartanGreen
                              : isDark || isMidnight || isAmerica
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
