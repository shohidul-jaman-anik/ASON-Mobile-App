import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../theme/theme_controller.dart';

final ThemeController themeController = Get.put(ThemeController());

TextStyle normalText = TextStyle(
  fontSize: 14.sp,
  color:
      themeController.currentTheme == darkTheme ? Colors.white : Colors.black,
  fontFamily: 'Gotham',
  fontWeight: FontWeight.w400,
);

TextStyle boldText = TextStyle(
  fontSize: 14.sp,
  color:
      themeController.currentTheme == darkTheme ? Colors.white : Colors.black,
  fontFamily: 'Gotham',
  fontWeight: FontWeight.w700,
);
//light
TextStyle lightText = TextStyle(
  fontSize: 14.sp,
  color:
      themeController.currentTheme == darkTheme ? Colors.white : Colors.black,
  fontFamily: 'Gotham',
  fontWeight: FontWeight.w300,
);
//medium
TextStyle mediumText = TextStyle(
  fontSize: 14.sp,
  color:
      themeController.currentTheme == darkTheme ? Colors.white : Colors.black,
  fontFamily: 'Gotham',
  fontWeight: FontWeight.w500,
);
//semi bold
TextStyle semiboldText = TextStyle(
  fontSize: 14.sp,
  color:
      themeController.currentTheme == darkTheme ? Colors.white : Colors.black,
  fontFamily: 'Gotham',
  fontWeight: FontWeight.w600,
);

TextStyle titleMediumText(BuildContext context) {
  return Theme.of(context).textTheme.titleMedium!.copyWith(
    fontWeight: FontWeight.bold,
    color: themeController.currentTheme == darkTheme ? Colors.white : Colors.black,
  );
}