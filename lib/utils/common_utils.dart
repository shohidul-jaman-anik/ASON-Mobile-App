import 'dart:math';

import 'package:ason/utils/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/theme_controller.dart';

String? currentSessionId;
showActionDialog(
    String title,
    String desc,
    // ignore: non_constant_identifier_names
    String OkBtnText,
    BuildContext context,
    bool isDark,
    bool isMidnight,
    bool isAmerica,
    bool isNeutral,
    bool isOcean,
    isWolverine,
    isSpartan,
    bool shouldShowCancelBtn,
    Function() onOk) {
  showCupertinoDialog(
    context: context,
    builder: (BuildContext context) {
      return CupertinoAlertDialog(
        title: Text(
          title,
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        content: Text(
          desc,
          style: TextStyle(color: Colors.black, fontSize: 14),
        ),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () async {
              Navigator.of(context).pop();
              onOk();
            },
            child: Text(
              OkBtnText,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      );
    },
  );
  // showDialog(
  //   context: context,
  //   builder: (BuildContext context) {
  //     return AlertDialog(
  //       backgroundColor: isSpartan
  //           ? Colors.black
  //           : isWolverine
  //               ? wolverineBlue
  //               : isAmerica
  //                   ? americaBlue
  //                   : isNeutral
  //                       ? neutralOrange
  //                       : isOcean
  //                           ? oceanBg
  //                           : null,
  //       title: Text(title,
  //           style: boldText.copyWith(
  //               color: isWolverine
  //                   ? wolverineYellow
  //                   : isDark || isMidnight || isAmerica || isSpartan
  //                       ? Colors.white
  //                       : null)),
  //       content: Text(desc,
  //           style: normalText.copyWith(
  //               color: isWolverine
  //                   ? wolverineYellow
  //                   : isDark || isMidnight || isAmerica || isSpartan
  //                       ? Colors.white
  //                       : Colors.black)),
  //       actions: <Widget>[
  //         if (shouldShowCancelBtn) ...[
  //           TextButton(
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //             },
  //             child: Text('Cancel',
  //                 style: normalText.copyWith(
  //                     color: isWolverine
  //                         ? wolverineYellow
  //                         : isDark || isMidnight || isAmerica || isSpartan
  //                             ? Colors.white
  //                             : Colors.black)),
  //           ),
  //         ],
  //         TextButton(
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //               onOk();
  //             },
  //             child: Text(OkBtnText,
  //                 style: normalText.copyWith(
  //                     color: isWolverine
  //                         ? wolverineYellow
  //                         : isDark || isMidnight || isAmerica || isSpartan
  //                             ? Colors.white
  //                             : Colors.black))),
  //       ],
  //     );
  //   },
  // );
}

class CommonUtils {
  static void showSnackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
    ));
  }

  static void showSnackBarWithAction(String message, String actionText, Function() onAction, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      action: SnackBarAction(
        label: actionText,
        onPressed: onAction,
      ),
    ));
  }

  // genereate random session id
  static String generateRandomString(int len) {
    var r = Random();
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuvwxyz!@#%^&*()_+';
    return List.generate(len, (index) => chars[r.nextInt(chars.length)]).join();
  }
}
