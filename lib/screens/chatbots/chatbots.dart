import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/theme_controller.dart';
import '../../utils/text_styles.dart';

class ChatbotsScreen extends StatefulWidget {
  const ChatbotsScreen({super.key});

  @override
  State<ChatbotsScreen> createState() => _ChatbotsScreenState();
}

class _ChatbotsScreenState extends State<ChatbotsScreen> {
  int theme = 0;
  SharedPreferences? prefs;
  String selectedModel = 'Chatbot 1';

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
              'Chatbots',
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
            padding: EdgeInsets.all(18.0.r),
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
                  padding:  EdgeInsets.all(5.r),
                  child: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          setState(() {
                            selectedModel = 'Chatbot 1';
                          });
                        },
                        title: Text(
                          'Chatbot 1',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Chatbot 1'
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
                            selectedModel = 'Chatbot 2';
                          });
                        },
                        title: Text(
                          'Chatbot 2',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Chatbot 2'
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
                            selectedModel = 'Chatbot 3';
                          });
                        },
                        title: Text(
                          'Chatbot 3',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Chatbot 3'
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
                            selectedModel = 'Chatbot 4';
                          });
                        },
                        title: Text(
                          'Chatbot 4',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Chatbot 4'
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
                            selectedModel = 'Chatbot 5';
                          });
                        },
                        title: Text(
                          'Chatbot 5',
                          style: boldText.copyWith(
                            color: isDark || isMidnight || isAmerica
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        trailing: Icon(
                          selectedModel == 'Chatbot 5'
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
