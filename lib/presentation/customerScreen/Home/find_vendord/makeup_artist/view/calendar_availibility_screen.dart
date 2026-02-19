import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/widgets/custom_back_button.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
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
          "Select Date",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.all(20.w),
        child: Column(
          children: [
           Container(
             width:double.maxFinite,
             decoration:BoxDecoration(
               borderRadius:BorderRadius.circular(12.r),
               color:ColorManager.gray,
             ),
             child:Padding(
               padding:EdgeInsets.all(12.w),
               child: Row(
                 children: [
                   Image(image:AssetImage(IconManager.information),height:16.h,width:16.w),
                   SizedBox(width:10.w),
                   Text(
                     "Vendor is available Sat-Sun only",
                     style: getSemiBold600Style18(color: ColorManager.black700),
                   ),
                 ],
               ),
             ),
           ),
            PrimaryButton(title:"Continue", onTap:(){})
          ],
        ),
      ),
    );
  }
}
