import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../theme/theme_controller.dart';
import '../../utils/text_styles.dart';
import 'model_controller.dart';

class ModelScreen extends StatefulWidget {
  const ModelScreen({super.key});

  @override
  State<ModelScreen> createState() => _ModelScreenState();
}

class _ModelScreenState extends State<ModelScreen> {
  int theme = 0;
  SharedPreferences? prefs;
  String selectedModel = 'Llama 3.1 8B';

  initSharedPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  void initState() {
    initSharedPrefs();
    super.initState();
  }


final modelController = Get.find<ModelController>();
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
                  : (isDark ||
                          isMidnight ||
                          isAmerica ||
                          isOcean ||
                          isSpartan ||
                          isLight)
                      ? Colors.white
                      : Colors.black,
            ),
            title: Text(
              'Models',
              style: titleMediumText(context).copyWith(
                color: isWolverine
                    ? wolverineYellow
                    : (isDark ||
                            isMidnight ||
                            isAmerica ||
                            isOcean ||
                            isSpartan ||
                            isLight)
                        ? Colors.white
                        : Colors.black,
              ),
            ),
          ),
          body: Padding(
              padding: EdgeInsets.all(18.0.r),
              child: Obx(() {
                return Column(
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
                              modelController.updateModel('Llama 3.1 8B');
                            },
                            title: Text(
                              'Llama 3.1 8B',
                              style: boldText.copyWith(
                                color: isDark || isMidnight || isAmerica
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                               modelController.selectedModel.value == 'Llama 3.1 8B'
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
                             modelController.updateModel('Gemma 2 9B');
                            },
                            title: Text(
                              'Gemma 2 9B',
                              style: boldText.copyWith(
                                color: isDark || isMidnight || isAmerica
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                              modelController.selectedModel.value == 'Gemma 2 9B'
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
                              modelController.updateModel('Smaug 34B'); 
                            },
                            title: Text(
                              'Smaug 34B',
                              style: boldText.copyWith(
                                color: isDark || isMidnight || isAmerica
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            trailing: Icon(
                             modelController.selectedModel.value == 'Smaug 34B'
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
                );
              })),
        );
      },
    );
  }
}
