import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../../core/constansts/color_manger.dart';
import '../../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../../core/constansts/image_manager.dart';
import '../../../../../../../core/resource/style_manager.dart';
import '../../../../../../../core/route/route_name.dart';
import '../../../../../../../core/widgets/custom_back_button.dart';
import '../../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../../core/widgets/primary_button.dart';

class CateringBooking extends StatefulWidget {
  const CateringBooking({super.key});

  @override
  State<CateringBooking> createState() => _CateringBookingState();
}

class _CateringBookingState extends State<CateringBooking> {
  //=================Checkbox===============
  bool interiorChecked = false;
  bool soundChecked = false;
  bool lightChecked = false;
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
              "Service Address",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              filled:true,
              hintText:"53 San Jacinto Street, Houston, TX, USA",
              suffixIcon:Icon(Icons.keyboard_arrow_down_outlined,size:20.sp,color:ColorManager.black300,),
            ) ,
            SizedBox(height:16.h),
            Text(
              "Estimated Time",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              filled:true,
              hintText:"Select time",
              suffixIcon:Icon(Icons.keyboard_arrow_down_outlined,size:20.sp,color:ColorManager.black300,),
            ),
            SizedBox(height:16.h),
            Row(
              children: [
                Text(
                  "Select Guests ",
                  style: getMedium500Style16(color: ColorManager.black700),
                ),
                Text(
                  "  (Min 30)",
                  style: getRegular400Style14(color: ColorManager.black700),
                ),
              ],
            ),
            SizedBox(height:16.h),
            CustomFromField(
              filled:true,
              hintText:"50 Guests",
              suffixIcon:Icon(Icons.keyboard_arrow_down_outlined,size:20.sp,color:ColorManager.black300,),
            ),
            SizedBox(height:16.h),
            Row(
              children: [
                Text(
                  "Side choice",
                  style: getSemiBold600Style16(color: ColorManager.black700),
                ),
                Text(
                  "(up to 2 items)",
                  style: getRegular400Style14(color: ColorManager.blackSeco),
                ),
              ],
            ),
            SizedBox(height:8.h),
            Container(
              decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(12.r),
                color:ColorManager.gray,
              ),
              child:Padding(
                padding:EdgeInsets.only(top:12.w,right:12.w,bottom:12.w),
                child: Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: interiorChecked,
                              activeColor: ColorManager.purpleShade,
                              onChanged: (value) {
                                setState(() {
                                  interiorChecked = value!;
                                });
                              },
                            ),
                            Text(
                              "Seasonal Vegetables",
                              style: getRegular400Style16(color: ColorManager.black700),
                            ),
                          ],
                        ),
                        Text(
                          "+\$5.00",
                          style: getRegular400Style16(color: ColorManager.black400),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisSize:MainAxisSize.min,
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              Checkbox(
                                value: soundChecked,
                                activeColor: ColorManager.purpleShade,
                                onChanged: (value) {
                                  setState(() {
                                    soundChecked = value!;
                                  });
                                },
                              ),
                              Text(
                                "Herb Roasted Potatoes",
                                style: getRegular400Style16(color: ColorManager.black700),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "+\$1.00",
                          style: getRegular400Style16(color: ColorManager.black400),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: lightChecked,
                              activeColor: ColorManager.purpleShade,
                              onChanged: (value) {
                                setState(() {
                                  lightChecked = value!;
                                });
                              },
                            ),
                            Text(
                              "Classic Caesar Side Salad",
                              style: getRegular400Style16(color: ColorManager.black700),
                            ),
                          ],
                        ),
                        Text(
                          "+\$5.00",
                          style: getRegular400Style16(color: ColorManager.black400),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisSize:MainAxisSize.min,
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              Checkbox(
                                value: soundChecked,
                                activeColor: ColorManager.purpleShade,
                                onChanged: (value) {
                                  setState(() {
                                    soundChecked = value!;
                                  });
                                },
                              ),
                              Text(
                                "Chef’s Signature Coleslaw",
                                style: getRegular400Style16(color: ColorManager.black700),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "+\$1.00",
                          style: getRegular400Style16(color: ColorManager.black400),
                        ),

                      ],
                    ),
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: lightChecked,
                              activeColor: ColorManager.purpleShade,
                              onChanged: (value) {
                                setState(() {
                                  lightChecked = value!;
                                });
                              },
                            ),
                            Text(
                              "Creamy Mashed Potatoes",
                              style: getRegular400Style16(color: ColorManager.black700),
                            ),
                          ],
                        ),
                        Text(
                          "+\$5.00",
                          style: getRegular400Style16(color: ColorManager.black400),
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height:20.h),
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
                            IconManager.question,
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
              Navigator.pushNamed(context, RouteName.cateringInformation);
            }),
          ],
        ),
      ),
    );
  }
}
