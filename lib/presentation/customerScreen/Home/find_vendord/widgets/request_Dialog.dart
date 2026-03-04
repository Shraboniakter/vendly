
// ignore_for_file: file_names

import 'package:david_nlm_orderid/core/constansts/color_manger.dart';
import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/primary_button.dart';


class RequestDialog extends StatelessWidget {
 const RequestDialog({super.key,});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Container(
          height:524.h,
          width:335.w,
          decoration:BoxDecoration(
            borderRadius:BorderRadius.circular(16.r),
            color:ColorManager.white,
          ),
          child:Padding(
            padding:EdgeInsets.symmetric(horizontal:23.w,vertical:20.w),
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.center,
              mainAxisAlignment:MainAxisAlignment.center,
              children: [
                Image(image:AssetImage(ImageManager.success),height:150.h,width:150.w,),
                SizedBox(height:40.h),
                Text(
                  "Request Sent!",
                  style: getBold700Style24(color: ColorManager.black700),
                ),
                SizedBox(height:12.h),
                Text(
                  textAlign:TextAlign.center,
                  "Your booking request has been sent. When vendor  will approve your request booking will confirm.",
                  style: getMedium500Style12(color: ColorManager.black300),
                ),
                SizedBox(height:24.h),
                PrimaryButton(
                  padding:EdgeInsets.symmetric(vertical:16.w), title:"Go Back to Home", onTap:(){
                  Navigator.pushNamed(context, RouteName.customerBottomNavScreen);
                }),
                SizedBox(height:24.h),
                GestureDetector(
                  onTap:(){
                    Navigator.pushNamed(context, RouteName.messageScreen);
                  },
                  child: Container(
                    alignment:Alignment.center,
                    height:50.h,
                    width:double.maxFinite,
                    decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(99.r),
                      color:ColorManager.white,
                      border:Border.all(width:1.w,color:ColorManager.purpleShade)
                    ),
                    child:Text(
                      textAlign:TextAlign.center,
                      "Send Vendor Message",
                      style: getMedium500Style16(color: ColorManager.purpleShade),
                    ),

                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
