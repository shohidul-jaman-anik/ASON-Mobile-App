import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';
import '../../auth/Views/register_screen.dart';
import '../controller/forgotpassword_controller.dart';

class ForgotpasswordotpScreen extends StatefulWidget {
  final String email;
  final SharedPreferences prefs;


  const ForgotpasswordotpScreen(
      {super.key, required this.prefs, required this.email});

  @override
  State<ForgotpasswordotpScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<ForgotpasswordotpScreen> {

    ForgotpasswordController controller = Get.find();
  Timer? _timer;
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    // startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> resetPassword() async {
    String otp = _otpController.text;
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    if (otp.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    if (password != confirmPassword) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match.')),
      );
      return;
    }

    var message =
        await controller.resetPassword(widget.email, password, otp);
    if (message.isNotEmpty) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
      controller.emailController.clear();
      Get.off(LoginScreen(prefs: widget.prefs));
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Forgot Password',
          style: titleMediumText(context).copyWith(color: Colors.white),
        ),
       
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0.r),
          child: Column(
            children: [
              space2,
              Image.asset(
                isDark
                    ? 'assets/images/logo_white.png'
                    : 'assets/images/logo_black.png',
                height: 120.h,
              ),
              space2,
              space1,
              space1,
              optFields(isDark, context),
            ],
          ),
        ),
      ),
    );
  }

  Column optFields(bool isDark, BuildContext context) {
    return Column(
      children: [
        space2,
        Pinput(
          length: 6,
          controller: _otpController,
        ),
        space2,
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            border: OutlineInputBorder(),
          ),
        ),
        space2,
        TextField(
          controller: _confirmPasswordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Confirm Password',
            border: OutlineInputBorder(),
          ),
        ),
        space2,
        Text(
          'Enter the code sent to ${widget.email}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13.sp,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        space2,
        SizedBox(
          height: 50.h,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: resetPassword,
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.white : Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  controller.isLoading.value
                      ? Padding(
                          padding: EdgeInsets.only(right: 5.w),
                          child: const CupertinoActivityIndicator(
                            color: Colors.white,
                          ),
                        )
                      : const SizedBox(),
                  Text(
                    'Reset Password',
                    style: boldText.copyWith(
                      color: !isDark ? Colors.white : Colors.black,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
        space2,
        Text.rich(
          TextSpan(
            text: 'Code is valid for 10 minutes.\n',
            style: TextStyle(
                fontSize: 13.sp,
                color: isDark ? Colors.white : Colors.black,
                height: 1.2.h),
            children: [
              TextSpan(
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    controller.forgotPassword();
                  },
                text: 'Click here',
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              TextSpan(
                text: ' to resend the code.',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
