import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';

class ChangePicture extends StatefulWidget {
  const ChangePicture({super.key});

  @override
  State<ChangePicture> createState() => _ChangePictureState();
}

class _ChangePictureState extends State<ChangePicture> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height:340.h,
      width:335.w,
      decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(12.r),
        color:ColorManager.white,
      ),
      child:Padding(
        padding:EdgeInsets.only(top:10.w,bottom:20.w,right:20.w,left:20.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.center,
          children: [
            Align(
              alignment:Alignment.topRight,
                child: IconButton(onPressed:(){Navigator.pop(context);}, icon:Icon(Icons.clear,size:20.sp,))),
          //  SizedBox(height:5.h),
            Text(
              "Change your picture",
              style: getSemiBold600Style18(color: ColorManager.black700),
            ),
            SizedBox(height:20.h),
            Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
            SizedBox(height:20.h),
            GestureDetector(
              onTap:(){},
              child: Container(
                width:double.maxFinite,
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(24.r),
                  color:ColorManager.gray,
                ),
                child:Padding(
                  padding:EdgeInsets.symmetric(horizontal:16.w,vertical:10.w),
                  child: Row(
                    children: [
                      Text(
                        "Take a photo",
                        style: getMedium500Style16(color: ColorManager.black700),
                      ),
                      SizedBox(width:10.w),
                      Image.asset(
                        IconManager.camera,
                        height: 24.h,
                        width: 24.w,
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height:20.h),
            SizedBox(height:20.h),
            GestureDetector(
              onTap:(){},
              child: Container(
                width:double.maxFinite,
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(24.r),
                  color:ColorManager.gray,
                ),
                child:Padding(
                  padding:EdgeInsets.symmetric(horizontal:16.w,vertical:10.w),
                  child: Row(
                    children: [
                      Text(
                        "Choose from your file",
                        style: getMedium500Style16(color: ColorManager.black700),
                      ),
                      SizedBox(width:10.w),
                      Image.asset(
                        IconManager.file,
                        height: 24.h,
                        width: 24.w,
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height:20.h),
            GestureDetector(
              onTap:(){},
              child: Container(
                width:double.maxFinite,
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(24.r),
                  color:ColorManager.gray,
                ),
                child:Padding(
                  padding:EdgeInsets.symmetric(horizontal:16.w,vertical:10.w),
                  child: Row(
                    children: [
                      Text(
                        "Delete Photo",
                        style: getMedium500Style16(color: ColorManager.red),
                      ),
                      SizedBox(width:10.w),
                      Image.asset(
                        IconManager.delete,
                        height: 24.h,
                        width: 24.w,
                        color:Colors.red,
                      )
                    ],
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
