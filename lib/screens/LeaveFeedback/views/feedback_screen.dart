import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../theme/theme_controller.dart';
import '../../../utils/common_utils.dart';
import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';
import '../controller/feedback_controller.dart';

class FeedbackScreen extends StatelessWidget {
  FeedbackScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {

      FeedbackController controller0 = Get.put(FeedbackController());
    var controller = Get.put(ThemeController());
    var isDark = controller.currentTheme == darkTheme;
    var isLight = controller.currentTheme == lightTheme;

    var isMidnight = controller.currentTheme == midnightTheme;
    var isAmerica = controller.currentTheme == americaTheme;
    var isNeutral = controller.currentTheme == neutralTheme;
    var isOcean = controller.currentTheme == oceanTheme;
    var isWolverine = controller.currentTheme == wolverineTheme;
    var isSpartan = controller.currentTheme == spartanTheme;

    return Scaffold(
      appBar: AppBar(

         backgroundColor: CupertinoColors.black,
        iconTheme: IconThemeData(
            color: isWolverine
                ? wolverineYellow
                : isNeutral
                    ? Colors.black
                    : isOcean || isSpartan || isAmerica || isLight
                        ? Colors.white
                        : null),
        title: const Text('Feedback'),
        titleTextStyle: titleMediumText(context).copyWith(
      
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
        // backgroundColor: Colors.black,
      ),
      body: Center(
        child: Padding(
          padding:  EdgeInsets.all(10.0.r),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                space2,
                Text(
                  'What is your feedback?',
                  style: normalText.copyWith(
                    fontSize: 18.sp,
                    color: isMidnight || isDark ? Colors.white : null,
                  ),
                ),
                space2,
                space2,
                TextFormField(
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Required";
                    }
                    return null;
                  },
                  maxLines: 5,
                  keyboardType: TextInputType.emailAddress,
                  controller: controller0.messageController,
                  decoration: InputDecoration(
                    alignLabelWithHint: true,
                    labelText: 'Message',
                    filled: true,
                    fillColor: isMidnight
                        ? midnightTextFieldColor
                        : const Color(0xffACACAC).withOpacity(0.1),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    enabledBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                    focusedBorder:  OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.r),
                      ),
                    ),
                  ),
                ),
                space2,
                space2,
                SizedBox(
                  height: 50.h,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (await controller0.feedback()) {
                          showActionDialog(
                              "Feedback Submitted",
                              "Thank you for your feedback. We will get back to you soon.",
                              "Ok",
                              // ignore: use_build_context_synchronously
                              context,
                              isDark,
                              isMidnight,
                              isAmerica,
                              isNeutral,
                              isOcean,
                              isWolverine,
                              isSpartan,
                              false,
                              () {});
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isWolverine
                          ? wolverineBlue
                          : isDark
                              ? Colors.white
                              : isMidnight
                                  ? midnightBoxColor
                                  : isAmerica
                                      ? americaBlue
                                      : isNeutral
                                          ? neutralGreen
                                          : isOcean
                                              ? oceanPurple
                                              : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Obx(() {
                      return controller0.isLoading.value
                          ? Padding(
                              padding: EdgeInsets.only(right: 5.w),
                              child: const CupertinoActivityIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Submit',
                              style: boldText.copyWith(
                                color: isWolverine
                                    ? wolverineYellow
                                    : isNeutral
                                        ? Colors.black
                                        : !isDark
                                            ? Colors.white
                                            : Colors.black,
                                fontSize: 16.sp,
                              ),
                            );
                    }),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
