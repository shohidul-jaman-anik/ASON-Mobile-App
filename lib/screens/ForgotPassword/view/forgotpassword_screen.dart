import 'package:ason/utils/pallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';
import '../controller/forgotpassword_controller.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});
  final _formKey = GlobalKey<FormState>();
  final ForgotpasswordController controller =
      Get.put(ForgotpasswordController());

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Scaffold(
      backgroundColor: bgGreyColor,
      appBar: AppBar(
        backgroundColor: CupertinoColors.black,
        title: Text(
          'Forgot Password',
          style: titleMediumText(context).copyWith(color: Colors.white),
        ),
       centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0.r),
          child: Column(
            children: [
              SizedBox(
                height: 70.h,
              ),
              Image.asset(
                isDark
                    ? 'assets/images/ason_text_logo.png'
                    : 'assets/images/ason_text_logo.png',
                height: 55.h,
              ),
              SizedBox(
                height: 20.h,
              ),
              Text(
                'Enter your email address \nbelow to reset your password.',
                style: TextStyle(fontSize: 16.sp),
                textAlign: TextAlign.center,
              ),
              space2,
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter email';
                    } else if (!GetUtils.isEmail(value)) {
                      return 'Please enter valid email';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Email',
                    filled: true,
                    fillColor: whiteColor,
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
              ),
              space2,
              Obx(() => SizedBox(
                    height: 60.h,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : () {
                              if (_formKey.currentState?.validate() == true) {
                                controller.forgotPassword();
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? Colors.white : Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? Padding(
                              padding: EdgeInsets.only(right: 5.w),
                              child: const CupertinoActivityIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Reset Password',
                              style: boldText.copyWith(
                                color: !isDark ? Colors.white : Colors.black,
                                fontSize: 16.sp,
                              ),
                            ),
                    ),
                  )),
              space2,
              TextButton(
                onPressed: () => Get.back(),
                child: Text('Back to Login', style: normalText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
