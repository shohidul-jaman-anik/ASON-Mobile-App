import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../theme/theme_controller.dart';
import '../../../utils/common_utils.dart';
import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';
import '../../home/home_screen.dart';
import '../controller/contactus_controller.dart';

class ContactUsScreen extends StatefulWidget {

  ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  ContactusController contactusController = Get.put(ContactusController());
  int _maxLines = 5;

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ThemeController());
    var isDark = controller.currentTheme == darkTheme;

    var isLight = controller.currentTheme == lightTheme;
    var isMidnight = controller.currentTheme == midnightTheme;
    var isAmerica = controller.currentTheme == americaTheme;
    var isNeutral = controller.currentTheme == neutralTheme;
    var isOcean = controller.currentTheme == oceanTheme;
    var isWolverine = controller.currentTheme == wolverineTheme;
    var isSpartan = controller.currentTheme == spartanTheme;
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: bgGreyColor,
        appBar: AppBar(
          centerTitle: true,
           backgroundColor: CupertinoColors.black,
          iconTheme: IconThemeData(
              color: isWolverine
                  ? wolverineYellow
                  : isNeutral
                      ? Colors.black
                      : isOcean || isSpartan || isAmerica || isLight
                          ? Colors.white
                          : null),
          title: const Text('Contact Us'),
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
        ),
        body: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18.0.r),
                  child: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              space2,
              TextFormField(
                controller: contactusController.subjectController,
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val!.isEmpty) {
                    return "Required";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Subject',
                  filled: true,
                  fillColor: isMidnight
                      ? midnightTextFieldColor
                      : whiteColor,
                  border:  OutlineInputBorder(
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
              TextFormField(
                controller: contactusController.messageController,
                maxLength: 500,
                maxLines: _maxLines,
                validator: (val) {
                  if (val!.isEmpty) {
                    return "Required";
                  }
                  return null;
                },
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  hintText: 'Message',
                  filled: true,
                  fillColor: isMidnight
                      ? midnightTextFieldColor
                      : whiteColor,
                  border:  OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(10.r),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.all(
                      Radius.circular(10.r),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.all(
                      Radius.circular(10.r),
                    ),
                  ),
                ),
                onChanged: (text){
                  final textLines = '\n'.allMatches(text).length + 1;
                  if (textLines >= _maxLines) {
                    setState(() {
                      _maxLines = textLines + 1;
                    });
                  }
                },
              ),
              space2,
              SizedBox(
                height: 60.h,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                        showCupertinoDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return CupertinoAlertDialog(
                              title: Text(
                                'Message Sent',
                                style: TextStyle(color: Colors.black, fontSize: 16),
                              ),
                              content: Text(
                                'A member of our team will contact you within two business days.',
                                style: TextStyle(color: Colors.black, fontSize: 14),
                              ),
                              actions: <Widget>[
                                CupertinoDialogAction(
                                  isDestructiveAction: true,
                                  onPressed: () async {
                                    contactusController.subjectController.clear();
                                    contactusController.messageController.clear();
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(builder: (context) => HomeScreen()),
                                          (Route<dynamic> route) => false,
                                    );
                                  },
                                  child: Text(
                                    'OK',
                                    style: TextStyle(fontSize: 16,color:Color(0xff0000ff) ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? Colors.white
                        : isMidnight
                            ? midnightBoxColor
                            : isAmerica
                                ? americaBlue
                                : isNeutral
                                    ? neutralGreen
                                    : isOcean
                                        ? oceanPurple
                                        : isWolverine
                                            ? wolverineBlue
                                            : Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: Obx(() {
                    return contactusController.isLoading.value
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
              // const Spacer(),
            ],
          ),
        ),
                  ),
                ));
  }
}
