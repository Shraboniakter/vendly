import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor:ColorManager.white,
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        child: SafeArea(
          child: Padding(
            padding:EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 54.h,
                  width: 54.w,
                  child: CustomBackButton(context),
                ),
                SizedBox(height:28.h),
                Container(
                  alignment:Alignment.center,
                  child: Column(
                    crossAxisAlignment:CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Forgot Password",
                        style: getSemiBold600Style24(
                          color: ColorManager.black700,
                        ),
                      ),
                      SizedBox(height:8.h),
                      Text(
                        "Recover your account password",
                        style: getRegular400Style16(
                          color: ColorManager.black300,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height:28.h),
                Text(
                  "Email",
                  style: getMedium500Style16(
                    color: ColorManager.black700,
                  ),
                ),
                SizedBox(height: 8.h),
                CustomFromField(
                  filled:true,
                  hintText: "Enter your email ..",
                ),
                SizedBox(height:28.h),
                CustomButton(
                    onTap:(){
                       Navigator.pushNamed(context, RouteName.forgotPasswordOtpScreen);
                    },
                    height:56.h,
                    text:"Send OTP"),
              ],
            ),

          ),
        ),
      ),
    );
  }
}
