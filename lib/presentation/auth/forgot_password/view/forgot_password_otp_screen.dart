import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/primary_button.dart';

class ForgotPasswordOtpScreen extends StatefulWidget {
  const ForgotPasswordOtpScreen({super.key});

  @override
  State<ForgotPasswordOtpScreen> createState() =>
      _ForgotPasswordOtpScreenState();
}

class _ForgotPasswordOtpScreenState extends State<ForgotPasswordOtpScreen> {
  final defaultpinTheme = PinTheme(
    height: 50.h,
    width: 50.w,
    textStyle: TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.w500,
      color: ColorManager.black700,
    ),
    decoration: BoxDecoration(
      color: ColorManager.normal25,
      borderRadius: BorderRadius.circular(20.r),
      // border: Border.all(color:ColorManager.black50, width: 1.w),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 54.h,
                  width: 54.w,
                  child: CustomBackButton(context),
                ),
                SizedBox(height: 28.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Verify your email account",
                      style: getSemiBold600Style24(
                        color: ColorManager.black700,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      textAlign: TextAlign.center,
                      "We sent a OTP to abc...@gmail.com enter 6 digit code that mentioned in the email",
                      style: getMedium500Style14(color: ColorManager.black300),
                    ),
                    SizedBox(height: 28.h),
                    Pinput(
                      length: 6,
                      submittedPinTheme: defaultpinTheme,
                      defaultPinTheme: defaultpinTheme,
                      disabledPinTheme: defaultpinTheme,
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          return "Veuillez entrer un code a 6 chiffres";
                        }
                        return null;
                      },
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      focusedPinTheme: defaultpinTheme,
                      onCompleted: (v) {},
                    ),
                    SizedBox(height: 40.h),
                    PrimaryButton(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteName.setNewPasswordScreen,
                        );
                      },
                      title: "Verify",
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Didn’t receive code?",
                          style: getRegular400Style16(
                            color: ColorManager.black300,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            //  Navigator.pushNamed(context, RouteName.signInScreen);
                          },
                          child: Text(
                            "Resend Code",
                            style: getSemiBold600Style16(
                              color: ColorManager.purpleShade,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
