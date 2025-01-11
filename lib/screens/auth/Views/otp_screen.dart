import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../theme/theme_controller.dart';
import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';
import '../../home/home_screen.dart';

class OTPScreen extends StatefulWidget {
  final SharedPreferences prefs;
  const OTPScreen({super.key, required this.prefs});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  Timer? _timer;
  Duration _duration = const Duration(minutes: 5);

  @override
  void initState() {
    super.initState();

    // startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_duration.inSeconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          _duration = _duration - const Duration(seconds: 1);
        });
      }
    });
  }

  String get formattedTime {
    int minutes = _duration.inMinutes;
    int seconds = _duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(16.0.r),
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
        const Pinput(
          length: 6,
        ),
        // OTPTextField(
        //   length: 6,
        //   width: MediaQuery.of(context).size.width,
        //   fieldWidth: (MediaQuery.of(context).size.width / 6) - 20,
        //   style: TextStyle(
        //     fontFamily: 'GothamMedium',
        //     color: isDark ? Colors.white : Colors.black,
        //     fontSize: 13,
        //     fontWeight: FontWeight.bold,
        //   ),
        //   otpFieldStyle: OtpFieldStyle(
        //     borderColor: isDark ? Colors.white : Colors.black,
        //     enabledBorderColor: isDark ? Colors.white : Colors.black,
        //     focusBorderColor: isDark ? Colors.white : Colors.black,
        //   ),
        //   textFieldAlignment: MainAxisAlignment.spaceAround,
        //   fieldStyle: FieldStyle.underline,
        //   onCompleted: (pin) {
        //     print("Completed: " + pin);
        //   },
        // ),
        space2,
        space2,
        Text(
          'Enter the code sent to test.email@gmail.com',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 1.sp,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        space2,
        space2,
        SizedBox(
          height: 50.h,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.white : defaultPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              'Verify Code',
              style: boldText.copyWith(
                color: !isDark ? Colors.white : Colors.black,
                fontSize: 16.sp,
              ),
            ),
          ),
        ),
        space2,
        space2,
        Text.rich(
          TextSpan(
            text: 'Code is valid for 5 minutes.\n',
            style: TextStyle(
                fontSize: 13.sp,
                color: isDark ? Colors.white : Colors.black,
                height: 1.2.h),
            children: [
              TextSpan(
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
        )
      ],
    );
  }
}
