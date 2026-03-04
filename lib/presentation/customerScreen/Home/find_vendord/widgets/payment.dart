import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/presentation/customerScreen/Home/find_vendord/widgets/request_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/primary_button.dart';

class Payment extends StatefulWidget {
  final ScrollController scrollController;

  const Payment({super.key, required this.scrollController});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          color: ColorManager.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              offset: const Offset(0, -4),
              blurRadius: 40,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 26.h),
          child: ListView(
            controller: widget.scrollController,
            shrinkWrap: true,
            children: [
              /// Title
              Text(
                "Add Your Payment Information",
                style: getSemiBold600Style16(color: ColorManager.black700),
              ),
              SizedBox(height: 20.h),

              /// Select Card
              Text(
                "Select Card",
                style: getSemiBold600Style14(color: ColorManager.black700),
              ),
              SizedBox(height: 8.h),
              CustomFromField(
                filled: true,
                hintText: "Select saved card",
                suffixIcon: Icon(
                  Icons.keyboard_arrow_down,
                  size: 20.sp,
                  color: ColorManager.black400,
                ),
              ),
              SizedBox(height: 20.h),

              /// Card Information
              Text(
                "Card Information",
                style: getSemiBold600Style14(color: ColorManager.black700),
              ),
              SizedBox(height: 8.h),

              /// Card Number
              CustomFromField(
                filled: true,
                hintText: "Card number",
                suffixIconConstraints: BoxConstraints(minWidth: 120.w),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      ImageManager.googlePay,
                      height: 16.h,
                      width: 24.w,
                    ),
                    SizedBox(width: 4.w),
                    Image.asset(
                      ImageManager.applePay,
                      height: 16.h,
                      width: 24.w,
                    ),
                    SizedBox(width: 4.w),
                    Image.asset(ImageManager.visa, height: 16.h, width: 24.w),
                    SizedBox(width: 4.w),
                    Image.asset(
                      ImageManager.mastercard,
                      height: 16.h,
                      width: 24.w,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),

              /// Expiry Date
              CustomFromField(filled: true, hintText: "MM/YY"),
              SizedBox(height: 8.h),

              /// CVC
              CustomFromField(filled: true, hintText: "CVC"),
              SizedBox(height: 20.h),

              /// Billing Address
              Text(
                "Billing Address",
                style: getSemiBold600Style14(color: ColorManager.black700),
              ),
              SizedBox(height: 8.h),
              CustomFromField(
                filled: true,
                hintText: "53 San Jacinto Street, Houston, TX, USA",
                suffixIcon: Icon(
                  Icons.keyboard_arrow_down,
                  size: 20.sp,
                  color: ColorManager.black400,
                ),
              ),
              SizedBox(height: 8.h),

              /// Terms Text
              Text(
                "By providing your card information, you allow Kenkeputa Inc to charge your card for future payments in accordance with their terms.",
                style: getRegular400Style12(color: ColorManager.black300),
              ),
              SizedBox(height: 20.h),

              /// Button
              PrimaryButton(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                title: "Send Booking Request",
                onTap: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return const RequestDialog();
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
