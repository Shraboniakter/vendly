import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';

class ResetSuccessScreen extends StatefulWidget {
  const ResetSuccessScreen({super.key});

  @override
  State<ResetSuccessScreen> createState() => _ResetSuccessScreenState();
}

class _ResetSuccessScreenState extends State<ResetSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body:SafeArea(
         child: Padding(
           padding:EdgeInsets.symmetric(horizontal:20.w,vertical:180.w),
           child: Column(
             crossAxisAlignment:CrossAxisAlignment.center,
             children: [
               Image(image:AssetImage(ImageManager.success),height:150.h,width:150.w,),
               SizedBox(height:44.h),
               Text(
                 "Password Changed!",
                 style: getSemiBold600Style24(
                   color: ColorManager.black700,
                 ),
               ),
               SizedBox(height:8.h),
               Text(
                 textAlign:TextAlign.center,
                 "Your new password has been changed successfully",
                 style: getRegular400Style16(
                   color: ColorManager.black300,
                 ),
               ),
              SizedBox(height:20.h),
              CustomButton(
                onTap:(){
                  Navigator.pushNamed(context, RouteName.signInScreen);
                },
                height:56.h,
                text:"Back to SignIn",)
             ],
           ),
         ),
       ),
    );
  }
}
