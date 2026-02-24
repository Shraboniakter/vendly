import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';

class SavedCreditCards extends StatefulWidget {
  const SavedCreditCards({super.key});

  @override
  State<SavedCreditCards> createState() => _SavedCreditCardsState();
}

class _SavedCreditCardsState extends State<SavedCreditCards> {
  List<String>cardName=[
    ImageManager.googlePay,
    ImageManager.applePay,
    ImageManager.visa,
    ImageManager.mastercard,
  ];
  List<String>title=[
    "Google Pay",
    "Apple Pay",
    "Visa",
    "Master card",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Saved Credit Cards",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.symmetric(horizontal:20.w,vertical:32.w),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.spaceBetween,
          children: [
           ListView.builder(
             itemCount:4,
               shrinkWrap:true,
               physics: NeverScrollableScrollPhysics(),
               itemBuilder:(context,index){
              return Padding(
                padding:EdgeInsets.only(top:12.w),
                child: Container(
                  decoration:BoxDecoration(
                    borderRadius:BorderRadius.circular(30.r),
                    border:Border.all(width:1.w,color:ColorManager.black50)
                  ),
                  child:Padding(
                    padding:EdgeInsets.symmetric(horizontal:15.w,vertical:12.w),
                    child: Row(
                      children: [
                        Image(image:AssetImage(cardName[index]),height:20.h,width:40.w,),
                        SizedBox(width:15.w),
                        Text(
                          title[index],
                          style: getRegular400Style14(color: ColorManager.black300),
                        ),
                      ],
                    ),
                  ),
                ),
              );
           }),
            SizedBox(height:40.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Add New Card", onTap:(){
              Navigator.pushNamed(context, RouteName.rewardScreen);
            })
          ],
        ),
      ),
    );
  }
}
