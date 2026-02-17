import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../viewmodel/signin_viewmodel.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    final password = ref.watch(signInPasswordProvider);
    return Scaffold(
      body: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageManager.splash),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 174,
              width: double.maxFinite,
              child: Padding(
                padding: EdgeInsets.only(top: 73.w),
                child: Column(
                  children: [
                    Text(
                      "Hi, Welcome Back! 👋",
                      textAlign: TextAlign.center,
                      style: getSemiBold600Style24(color: ColorManager.white),
                    ),
                    Text(
                      "Naznin Islam",
                      style: getMedium500Style14(color: ColorManager.white),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                // height:638.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: ColorManager.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28.r),
                    topRight: Radius.circular(28.r),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Email",
                          style: getMedium500Style16(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        CustomFromField(
                          filled: true,
                          hintText: "Enter your email address..",
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "Password",
                          style: getMedium500Style16(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        CustomFromField(
                          filled: true,
                          isSecured: password,
                          hintText: "Enter your password..",
                          suffixIcon: IconButton(
                            onPressed: () {
                              ref.read(signInPasswordProvider.notifier).state =
                                  !password;
                            },
                            icon: Icon(
                              password
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility,
                              size: 20.sp,
                              color: ColorManager.black300,
                            ),
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                RouteName.forgotPasswordScreen,
                              );
                            },
                            child: Text(
                              "Forgot password?",
                              style: getMedium500Style16(
                                color: ColorManager.red,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 5.h),
                        PrimaryButton(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RouteName.customerBottomNavScreen,
                            );
                          },
                          title: "Continue with Email",
                        ),
                        SizedBox(height: 28.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: 1.h,
                              width: 62.w,
                              color: ColorManager.black200,
                            ),
                            SizedBox(width: 12.w),
                            Text(
                              "Or continue with",
                              style: getMedium500Style14(
                                color: ColorManager.black300,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Container(
                              height: 1.h,
                              width: 62.w,
                              color: ColorManager.black200,
                            ),
                          ],
                        ),
                        SizedBox(height: 28.h),
                        Container(
                          height: 56.h,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24.r),
                            border: Border.all(
                              width: 1.w,
                              color: ColorManager.black50,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image(
                                image: AssetImage(ImageManager.google),
                                height: 24.h,
                                width: 24.w,
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                "Continue with Google",
                                style: getMedium500Style16(
                                  color: ColorManager.black700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Container(
                          height: 56.h,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24.r),
                            border: Border.all(
                              width: 1.w,
                              color: ColorManager.black50,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image(
                                image: AssetImage(ImageManager.apple),
                                height: 24.h,
                                width: 24.w,
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                "Continue with Apple",
                                style: getMedium500Style16(
                                  color: ColorManager.black700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 32.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have an account? ",
                              style: getRegular400Style16(
                                color: ColorManager.black300,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteName.signUpScreen,
                                );
                              },
                              child: Text(
                                "Sign Up",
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
