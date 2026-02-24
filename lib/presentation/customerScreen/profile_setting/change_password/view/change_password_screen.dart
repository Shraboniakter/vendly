import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/custom_text_field.dart';


class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  // ================= password Chack =============
  bool passwordCheck = true;
  bool confirmPasswordCheck = true;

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
          "Change Password",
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
              "The new password must be different from the current password",
              style: getMedium500Style18(color: ColorManager.black700),
            ),
            SizedBox(height:24.h),
            Text(
              "Password",
              style: getMedium500Style14(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              isSecured:passwordCheck,
              filled:true,
              hintText:"Enter your password",
              suffixIcon:IconButton(onPressed:(){
                setState(() {
                  passwordCheck = !passwordCheck;
                });
              }, icon:Icon(  passwordCheck ? Icons.visibility_off : Icons.visibility,)),
            ),
            SizedBox(height:24.h),
            Row(
              children: [
                Icon(
                  Icons.check,
                  size:20.sp,
                  color: ColorManager.purpleShade,
                ),
                SizedBox(width:5.w),
                Flexible(
                  child: Text(
                    "There must be at least 8 characters",
                    style: getMedium500Style12(color: ColorManager.purpleShade),
                  ),
                ),
              ],
            ),
            SizedBox(height:9.h),
            Row(
              children: [
                Icon(
                  Icons.check,
                  size:20.sp,
                  color: ColorManager.purpleShade,
                ),
                SizedBox(width:5.w),
                Flexible(
                  child: Text(
                    "There must be a unique code like @!#",
                    style: getMedium500Style12(color: ColorManager.purpleShade),
                  ),
                ),
              ],
            ),
            SizedBox(height:24.h),
            Text(
              "Confirm Password",
              style: getMedium500Style14(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              isSecured:confirmPasswordCheck,
              filled:true,
                hintText:"Enter your password",
              suffixIcon:IconButton(onPressed:(){
                setState(() {
                  confirmPasswordCheck = !confirmPasswordCheck;
                });
              }, icon:Icon( confirmPasswordCheck ? Icons.visibility_off : Icons.visibility,)),
            ),
            SizedBox(height:40.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Submit", onTap:(){})
          ],
        ),
      ),
    );
  }
}
