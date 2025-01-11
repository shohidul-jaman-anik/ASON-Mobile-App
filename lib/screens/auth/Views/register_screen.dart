import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../theme/theme_controller.dart';
import '../../../utils/common_utils.dart';
import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';
import '../../ForgotPassword/view/forgotpassword_screen.dart';
import '../../home/home_screen.dart';
import '../controller/auth_controller.dart';

enum ScreenOpts { login, register }

class LoginScreen extends StatefulWidget {
  final SharedPreferences prefs;
  const LoginScreen({super.key, required this.prefs});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObsecure = true;
  bool isLoginScreen = true;
  final _formKey = GlobalKey<FormState>();
  final _registerFormKey = GlobalKey<FormState>();

  final emailCtr = TextEditingController();
  final passCtr = TextEditingController();

  final registerEmailCtr = TextEditingController();
  final registerPassCtr = TextEditingController();
  final confirmPassCtr = TextEditingController();

  updateSwitchTap(bool value) {
    setState(() {
      isLoginScreen = value;
    });
  }

  @override
  void dispose() {
    emailCtr.clear();
    passCtr.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return GetBuilder(
        init: ThemeController(),
        builder: (controller) {
          return Scaffold(
            backgroundColor: bgGreyColor,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: bgGreyColor,
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.0.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    space2,
                    Image.asset(
                      'assets/images/ason_text_logo.png',
                      height: 55.h,
                      color: isDark ? whiteColor : blackColor,
                    ),
                    space2,
                    space1,
                    space1,
                    Center(
                      child: SizedBox(
                        width: 250.w,
                        child: SwitchButtons(
                          button1: 'LOGIN',
                          button2: 'REGISTER',
                          onTapButton1: () {
                            updateSwitchTap(true);
                          },
                          onTapButton2: () {
                            updateSwitchTap(false);
                          },
                          isFirstButtonSelected: isLoginScreen,
                        ),
                      ),
                    ),
                    // SizedBox(
                    //   width: MediaQuery.of(context).size.width * 0.7,
                    //   child: CustomSlidingSegmentedControl<ScreenOpts>(
                    //     isStretch: true,
                    //     isShowDivider: true,
                    //     dividerSettings:
                    //         DividerSettings(indent: 12, endIndent: 12),
                    //     innerPadding:  EdgeInsets.all(4.r),
                    //     decoration: BoxDecoration(
                    //       color: const Color(0xFFD1D1D6),
                    //       borderRadius: BorderRadius.circular(100.r),
                    //     ),
                    //     thumbDecoration: BoxDecoration(
                    //       color: isLightTheme
                    //           ? CupertinoColors.black
                    //           : CupertinoColors.white,
                    //       borderRadius: BorderRadius.circular(100.r),
                    //     ),
                    //     curve: Curves.easeOutCubic,
                    //     initialValue: ScreenOpts.login,
                    //     children: Map<ScreenOpts, Widget>.fromIterable(
                    //       ScreenOpts.values,
                    //       key: (opts) => opts as ScreenOpts,
                    //       value: (vale) {
                    //         final opts = vale as ScreenOpts;

                    //         return Column(
                    //           mainAxisSize: MainAxisSize.min,
                    //           children: [
                    //             Text(opts.name.toUpperCase(),
                    //                 style: TextStyle(
                    //                   fontFamily: 'GothamMedium',
                    //                   color: getTextColor(opts),
                    //                   fontSize: 13.sp,
                    //                   fontWeight: FontWeight.bold,
                    //                 )),
                    //           ],
                    //         );
                    //       },
                    //     ),
                    //     onValueChanged: (value) {
                    //       setState(() {
                    //         isLoginScreen = value == ScreenOpts.login;
                    //       });
                    //     },
                    //   ),
                    // ),
                    if (isLoginScreen) ...[loginFields(isDark, context)],
                    if (!isLoginScreen) ...[registerFields(isDark, context)],
                  ],
                ),
              ),
            ),
          );
        });
  }

  Color getTextColor(ScreenOpts opts) {
    if (!isLoginScreen) {
      return opts == ScreenOpts.login ? Colors.black : Colors.white;
    } else {
      return opts == ScreenOpts.login ? Colors.white : Colors.black;
    }
  }

  Widget loginFields(bool isDark, BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          space2,
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            controller: emailCtr,
            validator: (val) {
              if (val!.isEmpty) {
                return "Required";
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Email',
              filled: true,
              fillColor: whiteColor,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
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
          ),
          space1,
          TextFormField(
            controller: passCtr,
            style: const TextStyle(
              fontWeight: FontWeight.w400,
            ),
            validator: (val) {
              if (val!.isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.visiblePassword,
            obscureText: isObsecure,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                icon:
                    Icon(!isObsecure ? Icons.visibility : Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    isObsecure = !isObsecure;
                  });
                },
              ),
              labelText: 'Password',
              filled: true,
              fillColor: whiteColor,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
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
          ),
          space1,
          SizedBox(
            height: 60.h,
            width: double.infinity,
            child: GetBuilder<AuthController>(builder: (ctr) {
              return ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Get.to(() => HomeScreen());
                    // _login();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.white : Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ctr.isLoading.value
                        ? Padding(
                            padding: EdgeInsets.only(right: 5.w),
                            child: const CupertinoActivityIndicator(
                              color: Colors.white,
                            ),
                          )
                        : const SizedBox(),
                    Text(
                      'LOGIN',
                      style: boldText.copyWith(
                        color: !isDark ? Colors.white : Colors.black,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          space1,
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ForgotPasswordScreen(),
                  ),
                );
              },
              child: Text(
                'Forgot Password?',
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget registerFields(bool isDark, BuildContext context) {
    return Form(
      key: _registerFormKey,
      child: Column(
        children: [
          space2,
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            controller: registerEmailCtr,
            validator: (val) {
              if (val!.isEmpty) {
                return "Required";
              }
              if (!GetUtils.isEmail(val)) {
                return "Invalid email";
              }

              return null;
            },
            decoration: InputDecoration(
              labelText: 'Email',
              filled: true,
              fillColor: whiteColor,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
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
          ),
          space1,
          TextFormField(
            controller: registerPassCtr,
            style: const TextStyle(
              fontWeight: FontWeight.w400,
            ),
            validator: (val) {
              if (val!.isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.visiblePassword,
            obscureText: isObsecure,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                icon:
                    Icon(!isObsecure ? Icons.visibility : Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    isObsecure = !isObsecure;
                  });
                },
              ),
              labelText: 'Password',
              filled: true,
              fillColor: whiteColor,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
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
          ),
          space1,
          TextFormField(
            controller: confirmPassCtr,
            style: const TextStyle(
              fontWeight: FontWeight.w400,
            ),
            validator: (val) {
              if (val!.isEmpty) {
                return "Required";
              }
              if (val != registerPassCtr.text) {
                return "Passwords do not match";
              }
              return null;
            },
            keyboardType: TextInputType.visiblePassword,
            obscureText: isObsecure,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                icon:
                    Icon(!isObsecure ? Icons.visibility : Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    isObsecure = !isObsecure;
                  });
                },
              ),
              labelText: 'Confirm Password',
              filled: true,
              fillColor: whiteColor,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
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
          ),
          space1,
          SizedBox(
            height: 60.h,
            width: double.infinity,
            child: GetBuilder<AuthController>(builder: (ctr) {
              return ElevatedButton(
                onPressed: () {
                  if (_registerFormKey.currentState!.validate()) {
                    _register();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.white : Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ctr.isLoading.value
                        ? Padding(
                            padding: EdgeInsets.only(right: 5.w),
                            child: const CupertinoActivityIndicator(
                              color: Colors.white,
                            ),
                          )
                        : const SizedBox(),
                    Text(
                      'REGISTER',
                      style: boldText.copyWith(
                        color: !isDark ? Colors.white : Colors.black,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          space1,
        ],
      ),
    );
  }

  _login() {
    Get.find<AuthController>()
        .login(email: emailCtr.text.trim(), password: passCtr.text.trim())
        .then((value) {
      if (value?.token?.isNotEmpty == true) {
        Get.to(() => HomeScreen());
      }
    });
  }

  _register() {
    Get.find<AuthController>()
        .register(
            email: registerEmailCtr.text.trim(),
            password: registerPassCtr.text.trim())
        .then((value) {
      if (value != null) {
        showActionDialog(
            "User Registration",
            "User Registration Successful, Please check your email to verify your account",
            "Ok",
            // ignore: use_build_context_synchronously
            context,
            false,
            false,
            false,
            false,
            false,
            false,
            false,
            false, () {
          registerEmailCtr.clear();
          registerPassCtr.clear();
          confirmPassCtr.clear();
        });
      }
    });
  }
}

class SwitchButtons extends StatelessWidget {
  final String button1;
  final String button2;

  final VoidCallback onTapButton1;
  final VoidCallback onTapButton2;
  final bool isFirstButtonSelected;
  const SwitchButtons(
      {super.key,
      required this.button1,
      required this.button2,
      required this.onTapButton1,
      required this.onTapButton2,
      required this.isFirstButtonSelected});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: onTapButton1,
                child: Container(
                  height: 45.h,
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  decoration: BoxDecoration(
                    color:
                        isFirstButtonSelected ? Colors.black : whiteColor,
                    borderRadius:
                        const BorderRadius.horizontal(left: Radius.circular(8)),
                  ),
                  child: Center(
                    child: Text(
                      button1,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color:
                            isFirstButtonSelected ? whiteColor : blackColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: onTapButton2,
                child: Container(
                  height: 45.h,
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  decoration: BoxDecoration(
                    color: !isFirstButtonSelected
                        ? blackColor
                        : whiteColor,
                    borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(8)),
                  ),
                  child: Center(
                    child: Text(
                      button2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: !isFirstButtonSelected
                            ? whiteColor
                            : blackColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
