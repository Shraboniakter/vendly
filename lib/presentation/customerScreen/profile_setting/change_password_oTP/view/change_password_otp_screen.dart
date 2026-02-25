import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/primary_button.dart';

class ChangePasswordOtpScreen extends StatefulWidget {
  const ChangePasswordOtpScreen({super.key});

  @override
  State<ChangePasswordOtpScreen> createState() => _ChangePasswordOtpScreenState();
}

class _ChangePasswordOtpScreenState extends State<ChangePasswordOtpScreen> {
  // ============== pinput theme =============
  final defaultPinTheme = PinTheme(
    height: 50.h,
    width: 50.w,
    textStyle: TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.w500,
      color: ColorManager.black700,
    ),
    decoration: BoxDecoration(
      color: ColorManager.normal25,
      borderRadius: BorderRadius.circular(10.r),
      // border: Border.all(color:ColorManager.black50, width: 1.w),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Forgot Password",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.symmetric(horizontal:20.w,vertical:24.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Text(
              textAlign:TextAlign.start,
              "We sent a reset link to abc...@gmail.com enter 6 digit code that mentioned in the email",
              style: getMedium500Style18(color: ColorManager.black700),
            ),
            SizedBox(height:24.h),
            Pinput(
              length: 6,
              submittedPinTheme: defaultPinTheme,
              defaultPinTheme: defaultPinTheme,
              disabledPinTheme: defaultPinTheme,
              validator: (value) {
                if (value == null || value.length < 6) {
                  return "Veuillez entrer un code a 6 chiffres";
                }
                return null;
              },
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              focusedPinTheme: defaultPinTheme,
              onCompleted: (v) {},
            ),
            SizedBox(height:40.h),
            PrimaryButton(
                padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Verify OTP", onTap:(){})
          ],
        ),
      ),
    );
  }
}
