import 'package:david_nlm_orderid/core/constansts/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorManager.white,
      appBar:AppBar(
        backgroundColor:ColorManager.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle:true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title:Text("Sign Up", style: getSemiBold600Style18(color: ColorManager.b),),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        child: Padding(
          padding:EdgeInsets.symmetric(horizontal:20.w,vertical:28.w),
          child: Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              Padding(
                padding:EdgeInsets.symmetric(horizontal:20.w),
                  child: Column(
                    crossAxisAlignment:CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Complete Your Account",
                        textAlign:TextAlign.center,
                        style: getSemiBold600Style24(color: ColorManager.b),
                      ),
                      SizedBox(height:8.h),
                      Text(
                        "Fill your information below or register with your social account.",
                        textAlign:TextAlign.center,
                        style: getRegular400Style16(color: ColorManager.black300),
                      ),
                      SizedBox(height:28.h),
                      Container(
                        height:118.h,
                        width:118.w,
                        decoration:BoxDecoration(
                          shape:BoxShape.circle,
                          color:ColorManager.black200
                        ),
                      ),
                    ],
                  ),
              ),
              SizedBox(height:18.h),
              Text(
                "First Name",
                style: getMedium500Style16(
                  color: ColorManager.b,
                ),
              ),
              SizedBox(height: 8.h),
              CustomFromField(
                filled:true,
                hintText: "Enter your first name..",
              ),
              SizedBox(height: 16.h),
              Text(
                "Last Name",
                style: getMedium500Style16(
                  color: ColorManager.b,
                ),
              ),
              SizedBox(height: 8.h),
              CustomFromField(
                filled:true,
                hintText: "Enter your last name..",
              ),
              SizedBox(height: 16.h),
              Text(
                "Email",
                style: getMedium500Style16(
                  color: ColorManager.b,
                ),
              ),
              SizedBox(height: 8.h),
              CustomFromField(
                filled:true,
                hintText: "Enter your email address..",
              ),
              SizedBox(height: 16.h),
              Text(
                "Date of Birth",
                style: getMedium500Style16(
                  color: ColorManager.b,
                ),
              ),
              SizedBox(height: 8.h),
              CustomFromField(
                filled:true,
                hintText: "Enter your Date of Birth..",
              ),
              SizedBox(height:28.h),
              CustomButton(
                height:56.h,
                onTap: () {
                    Navigator.pushNamed(context, RouteName.newPasswordScreen,);
                },
                text:"Create New Account",
              ),
              SizedBox(height:24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: getRegular400Style16(color: ColorManager.black300),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, RouteName.signInScreen);
                    },
                    child: Text(
                      "Sign In",
                      style: getSemiBold600Style16(color: ColorManager.purpleShade),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
