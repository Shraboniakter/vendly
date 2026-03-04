import 'package:david_nlm_orderid/core/constansts/color_manger.dart';
import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../widgets/custom_back_button.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text("Sign Up"),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Complete Your Account",
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Fill your information below or register with your social account.",
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 28.h),
                    Stack(
                      children:[ Container(
                        height: 100.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: theme.colorScheme.surface,
                        ),
                        child: Image.asset(IconManager.profileIcon),
                      ),
                        Positioned(
                          bottom:6.w,
                          right:4.w,
                          child: GestureDetector(
                            onTap: () {
                              // showModalBottomSheet(
                              //   context: context,
                              //   backgroundColor: Colors.transparent,
                              //   isScrollControlled: true,
                              //   builder: (context) {
                              //     return Center(
                              //       child: ChangePicture(),
                              //     );
                              //   },
                              // );
                            },
                            child: Container(
                              // height: 31.h,
                              // width: 31.w,
                              decoration: BoxDecoration(
                                color: ColorManager.purpleShade,
                                border: Border.all(
                                  width: 3.w,
                                  color: ColorManager.white,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding:EdgeInsets.all(8.0),
                                child: SvgPicture.asset(
                                  IconManager.add,
                                  height: 14.h,
                                  width: 14.w,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ]
                    //  child: Image.asset(IconManager.profileIcon),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Text("First Name", style: theme.textTheme.titleMedium),
              SizedBox(height: 8.h),
              CustomFromField(
                controller: firstNameController,
                filled: true,
                hintText: "Enter your first name..",
              ),
              SizedBox(height: 16.h),
              Text("Last Name", style: theme.textTheme.titleMedium),
              SizedBox(height: 8.h),
              CustomFromField(
                controller: lastNameController,
                filled: true,
                hintText: "Enter your last name..",
              ),
              SizedBox(height: 16.h),
              Text("Email", style: theme.textTheme.titleMedium),
              SizedBox(height: 8.h),
              CustomFromField(
                controller: emailController,
                filled: true,
                hintText: "Enter your email address..",
              ),
              SizedBox(height: 16.h),
              Text("Date of Birth", style: theme.textTheme.titleMedium),
              SizedBox(height: 8.h),
              CustomFromField(
                controller: dobController,
                filled: true,
                hintText: "Enter your Date of Birth..",
              ),
              SizedBox(height: 28.h),
              PrimaryButton(
                onTap: () {
                  Navigator.pushNamed(context, RouteName.newPasswordScreen);
                },
                title: "Create New Account",
              ),
              SizedBox(height: 24.h),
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
                      style: getSemiBold600Style16(
                        color: ColorManager.purpleShade,
                      ),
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
