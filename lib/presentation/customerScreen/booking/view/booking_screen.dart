import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/widgets/custom_back_button.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {

  int selectedIndex = 0;
//========== tavBar title
  List<String>tabVarTitle =["Upcoming","Active","Pending"];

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
          "Booking",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.all(20.w),
        child: Column(
          children: [
            // ======================= tabVar ========================
            Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: List.generate(tabVarTitle.length, (index) {
                final isSelected = selectedIndex == index;
                return Padding(
                  padding: EdgeInsets.only(right:8.w),
                  child: GestureDetector(
                    onTap:(){
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99.r),
                        color:isSelected?ColorManager.purpleShade:ColorManager.gray,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 10.h,
                      ),
                      child: Text(
                        tabVarTitle[index] ,
                        style: getMedium500Style16(
                          color:isSelected?ColorManager.white:ColorManager.black700,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height:20.h),
            Container(
              decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(16.w),
                color:ColorManager.gray,
                border: Border.all(
                  color: Colors.black.withOpacity(0.04),
                  width: 1,
                ),
              ),
              child:Padding(
                padding:EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment:CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(IconManager.clock,height:16.h,width:16.w),
                        SizedBox(width:4.w),
                        Text(
                          "Fri, Jun 24",
                          style: getMedium500Style14(color: ColorManager.black400),
                        ),
                        SizedBox(width:8.w),
                        Container(height:4.h,width:4.w,decoration:BoxDecoration(shape:BoxShape.circle,color:ColorManager.black400),),
                        SizedBox(width:8.w),
                        Text(
                          "09:00 AM- 12:00 PM",
                          style: getMedium500Style14(color: ColorManager.black400),
                        ),
                      ],
                    ),
                    SizedBox(height:11.h),
                    Container(height:1.h,width:double.maxFinite,decoration:BoxDecoration(shape:BoxShape.circle,color:ColorManager.border),),
                    SizedBox(height:11.h),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
