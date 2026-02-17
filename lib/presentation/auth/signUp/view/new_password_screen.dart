import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../viewmodel/sign_up_viewmodel.dart';

class NewPasswordScreen extends ConsumerStatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  ConsumerState<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends ConsumerState<NewPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final password = ref.watch(newPasswordProvider);
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Sign Up",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "New Password",
                        style: getSemiBold600Style24(
                          color: ColorManager.black700,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        textAlign: TextAlign.center,
                        "Your new password must be different from previously used passwords.",
                        style: getRegular400Style16(
                          color: ColorManager.black300,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28.h),
                Text(
                  "New Password",
                  style: getMedium500Style16(color: ColorManager.black700),
                ),
                SizedBox(height: 8.h),
                CustomFromField(
                  isSecured: password,
                  filled: true,
                  hintText: "Enter new password..",
                  suffixIcon: IconButton(
                    onPressed: () {
                      ref.read(newPasswordProvider.notifier).state = !password;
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
                SizedBox(height: 16.h),
                Text(
                  "Confirm Password",
                  style: getMedium500Style16(color: ColorManager.black700),
                ),
                SizedBox(height: 8.h),
                CustomFromField(
                  isSecured: password,
                  filled: true,
                  hintText: "Confirm your password..",
                  suffixIcon: IconButton(
                    onPressed: () {
                      ref.read(newPasswordProvider.notifier).state = !password;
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
                SizedBox(height: 28.h),
                PrimaryButton(
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.emailVerification);
                  },
                  title: "Create New Password",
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
      ),
    );
  }
}
