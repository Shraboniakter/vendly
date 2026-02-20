import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_text_field.dart';
import 'package:david_nlm_orderid/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../../core/widgets/custom_back_button.dart';

class MakeupBookingDetailsScreen extends StatefulWidget {
  const MakeupBookingDetailsScreen({super.key});

  @override
  State<MakeupBookingDetailsScreen> createState() =>
      _MakeupBookingDetailsScreenState();
}

class _MakeupBookingDetailsScreenState
    extends State<MakeupBookingDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Booking Details",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Container(
              // height: 42.h,
              // width: 182.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(99.r),
                border: Border.all(
                  width:1.w,
                  color: ColorManager.purpleShade,
                ),
              ),
              child: Padding(
                padding:EdgeInsets.symmetric(horizontal:12.w,vertical:8.w),
                child: Row(
                  mainAxisSize:MainAxisSize.min,
                  children: [
                    Image(
                      image: AssetImage(ImageManager.booking),
                      height: 24.h,
                      width: 24.w,
                      color: ColorManager.purpleShade,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      "31 Dec 2025",
                      style: getSemiBold600Style16(color: ColorManager.black400),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: 20.sp,
                      color: ColorManager.black300,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height:20.h),
            Text(
              "Service Start Time",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              filled:true,
              hintText:"Select time",
              suffixIcon:Icon(Icons.keyboard_arrow_down_outlined,size:20.sp,color:ColorManager.black300,),
            ) ,
            SizedBox(height:16.h),
            Text(
              "Service Duration",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              filled:true,
              hintText:"Select service length",
              suffixIcon:Icon(Icons.keyboard_arrow_down_outlined,size:20.sp,color:ColorManager.black300,),
            ),
            SizedBox(height:20.h),
            Text(
              "Reference Images",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:12.h),
            Container(
              height:207.h,
              width:double.maxFinite,
              decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(16.r),
                border:Border.all(color:ColorManager.black100),
                color:ColorManager.white
              ),
              child:Padding(
                padding:EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment:CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(IconManager.imageUpload,height:50.h,width:50.w,),
                    SizedBox(height:8.h),
                    Text(
                      "Drop your images here",
                      style: getMedium500Style14(color: ColorManager.black500),
                    ),
                    SizedBox(height:6.h),
                    Text(
                      "jpg, jpeg, png (max 10 images)",
                      style: getRegular400Style12(color: ColorManager.black300),
                    ),
                    SizedBox(height:20.h),
                   Padding(
                     padding: EdgeInsets.symmetric(horizontal:82.w),
                     child: PrimaryButton(
                         title:"Browse", onTap:(){}),
                   )
                  ],
                ),
              ),
            ),
            SizedBox(height:32.h),
            Align(
              alignment:Alignment.centerRight,
              child: Container(
                decoration:BoxDecoration(
                    borderRadius:BorderRadius.circular(100.r),
                    border:Border.all(width:0.5.w,color:ColorManager.normal200),
                    color:ColorManager.white
                ),
                child:Padding(
                  padding:EdgeInsets.all(10.w),
                  child: Row(
                    mainAxisSize:MainAxisSize.min,
                    children: [
                      Container(
                        decoration:BoxDecoration(
                            shape:BoxShape.circle,
                            color:ColorManager.purpleShade
                        ),
                        child: Padding(
                          padding:EdgeInsets.all(8.w),
                          child: SvgPicture.asset(
                            IconManager.chat1,
                            height:20,
                            width:20,
                            colorFilter: ColorFilter.mode(
                              ColorManager.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width:8.w),
                      Text(
                        "Do you have any\nquestion?",
                        style: getSemiBold600Style12(color: ColorManager.black400),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height:20.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Proceed to Request Booking", onTap:(){
              Navigator.pushNamed(context, RouteName.makeupBookingInformationScreen);
            }),
          ],
        ),
      ),
    );
  }
}
