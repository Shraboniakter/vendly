import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../view_model/forgot_password_view_model.dart';

class SetNewPasswordScreen extends ConsumerStatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  ConsumerState<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends ConsumerState<SetNewPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final password = ref.watch(forgotPasswordProvider);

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
                        "Reset Password",
                        style: getSemiBold600Style24(
                          color: ColorManager.black700,
                        ),
                      ),
                      SizedBox(height:8.h),
                      Text(
                        "Enter your new password",
                        style: getRegular400Style16(
                          color: ColorManager.black300,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height:28.h),
                Text(
                  "New Password",
                  style: getMedium500Style16(
                    color: ColorManager.black700,
                  ),
                ),
                SizedBox(height: 8.h),
                CustomFromField(
                  isSecured:password,
                  filled:true,
                  hintText: "Enter new password..",
                  suffixIcon: IconButton(
                    onPressed: () {
                      ref.read(forgotPasswordProvider.notifier).state = !password;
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
                SizedBox(height:16.h),
                Text(
                  "Confirm Password",
                  style: getMedium500Style16(
                    color: ColorManager.black700,
                  ),
                ),
                SizedBox(height: 8.h),
                CustomFromField(
                  isSecured:password,
                  filled:true,
                  hintText: "Confirm your password..",
                  suffixIcon: IconButton(
                    onPressed: () {
                      ref.read(forgotPasswordProvider.notifier).state = !password;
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
                SizedBox(height:28.h),
                PrimaryButton(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.resetSuccessScreen);
                    },
                    title:"Reset Password"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
