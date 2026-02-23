import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/constansts/icon_manager.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';
import '../../../../widgets/custom_text_field.dart';

class PromoCodeScreen extends StatefulWidget {
  const PromoCodeScreen({super.key});

  @override
  State<PromoCodeScreen> createState() => _PromoCodeScreenState();
}

class _PromoCodeScreenState extends State<PromoCodeScreen> {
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
          "Enter Promo Code",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.symmetric(horizontal:20.w,vertical:40.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Align(
              alignment:Alignment.center,
              child: Text(
                textAlign:TextAlign.center,
                "Enter a Vendy promo code to enjoy discount off your bookings",
                style: getMedium500Style16(color: ColorManager.black300),
              ),
            ),
            SizedBox(height:32.h),
            Text(
              "Promo",
              style: getBold700Style14(color: ColorManager.black300),
            ),
            SizedBox(height: 8.h),
            CustomFromField(
              filled:true,
              prefixIcon: Padding(
                padding:EdgeInsets.all(16.w),
                child: SvgPicture.asset(
                  IconManager.discount,
                  height:20.h,
                  width:20.w,
                ),
              ),
              hintText:"Enter your promo",
            ),
            SizedBox(height:24.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Apply Code", onTap:(){})
          ],
        ),
      ),
    );
  }
}
