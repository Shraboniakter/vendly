import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/primary_button.dart';

class ProfileForgotPasswordScreen extends StatefulWidget {
  const ProfileForgotPasswordScreen({super.key});

  @override
  State<ProfileForgotPasswordScreen> createState() => _ProfileForgotPasswordScreenState();
}

class _ProfileForgotPasswordScreenState extends State<ProfileForgotPasswordScreen> {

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
              "Please enter your email to reset the password",
              style: getMedium500Style18(color: ColorManager.black700),
            ),
            SizedBox(height:24.h),
            Text(
              "Email",
              style: getMedium500Style14(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              filled:true,
              hintText:"Enter your email",
            ),
            SizedBox(height:40.h),
            PrimaryButton(
                padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Send OTP", onTap:(){
              Navigator.pushReplacementNamed(context, RouteName.changePasswordOtpScreen);

            })
          ],
        ),
      ),
    );
  }
}
