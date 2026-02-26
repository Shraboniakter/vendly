import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/presentation/widgets/custom_text_field.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';

class AddCard extends StatefulWidget {
  final ScrollController scrollController;

  const AddCard({super.key,required this.scrollController});

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
         decoration:BoxDecoration(
           color:ColorManager.white,
           borderRadius:BorderRadius.only(topLeft:Radius.circular(16.r),topRight:Radius.circular(16.r))
         ),
        child:ListView(
          controller: widget.scrollController,
        //  physics:NeverScrollableScrollPhysics(),
          padding:EdgeInsets.symmetric(horizontal:20.w,vertical:25.w),
          children: [
            Align(
              alignment:Alignment.topRight,
              child: IconButton(onPressed:(){
                Navigator.pop(context);
              }, icon:Icon(Icons.clear,size:20.sp,)),
            ),
            SizedBox(height:5.h),
            Align(
              alignment:Alignment.center,
              child: Text(
                "Add Card",
                style: getMedium500Style16(color: ColorManager.black700),
              ),
            ),
            SizedBox(height:20.h),
            Image(image:AssetImage(ImageManager.creditCard),height:210.h,width:double.maxFinite,),
            SizedBox(height:20.h),
            Text(
              "Credit Card Info",
              style: getSemiBold600Style18(color: ColorManager.black700),
            ),
            SizedBox(height:16.h),
            Container(
              height:1.h,
              width:double.maxFinite,
              color:ColorManager.black50,
            ),
            SizedBox(height:16.h),
            Text(
              "Card Holder Name",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              hintText:"Enter your full name",
              filled:true,
            ),
            SizedBox(height:16.h),
            Text(
              "Card Number",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              hintText:"Enter your card number",
              filled:true,
            ),
            SizedBox(height:16.h),
            Text(
              "Validity Date MMYY",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              hintText:"Enter validity date",
              filled:true,
            ),
            SizedBox(height:16.h),
            Text(
              "CVV",
              style: getMedium500Style16(color: ColorManager.black700),
            ),
            SizedBox(height:8.h),
            CustomFromField(
              isSecured:true,
              filled:true,
            ),
            SizedBox(height:16.h),
            Container(
              height:1.h,
              width:double.maxFinite,
              color:ColorManager.black50,
            ),
            SizedBox(height:16.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Save Card",onTap:(){
              Navigator.pushReplacementNamed(context, RouteName.savedCreditCards);
            })
          ],
        ),
      ),
    );
  }
}
