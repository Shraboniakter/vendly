import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_back_button.dart';
import 'add_card.dart';

class PaymentsPayoutScreen extends StatefulWidget {
  const PaymentsPayoutScreen({super.key});

  @override
  State<PaymentsPayoutScreen> createState() => _PaymentsPayoutScreenState();
}

class _PaymentsPayoutScreenState extends State<PaymentsPayoutScreen> {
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
          "Payments & Payouts",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 32.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: ColorManager.gray,
              ),
              child: Padding(
                padding:EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 80.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorManager.purpleShade3,
                      ),
                      child: Padding(
                        padding:EdgeInsets.symmetric(horizontal:15.w,vertical:15.w),
                        child: Image.asset(
                          IconManager.creditCard,
                          height: 60.h,
                          width: 60.w,
                        ),
                      ),
                    ),
                    SizedBox(height:20.h),
                    Text(
                      "No Bank Account Added",
                      style: getSemiBold600Style18(color: ColorManager.black700),
                    ),
                    SizedBox(height:8.h),
                    Text(
                      textAlign:TextAlign.center,
                      "You haven’t added a bank account yet. Add one now to receive payments smoothly and manage your earnings without interruptions.",
                      style: getRegular400Style14(color: ColorManager.black300),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height:60.h),
            PrimaryButton(
              padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Add Bank Account Card", onTap:(){
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) {
                  return DraggableScrollableSheet(
                    initialChildSize: 0.85,
                    minChildSize: 0.5,
                    maxChildSize: 0.95,
                    expand: false,
                    builder: (_, controller) {
                      return AddCard(scrollController: controller);
                    },
                  );
                },
              );
            })
          ],
        ),
      ),
    );
  }
}
