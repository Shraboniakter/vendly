
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/route/route_name.dart';
import 'common_input_field.dart';
import 'custom_dropdown_button.dart';
import 'field_label.dart';

class ConfirmPaymentBottomSheet extends StatelessWidget {
  const ConfirmPaymentBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> categoryList = [
      "Wedding Ceremony",
      "Decoration",
      "Catering",
      "Photography",
      "Music & DJ",
    ];

    return Container(
      // BottomSheet-er height screen-er 90% porjonto hote pare
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom, // Keyboard spacing
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Joto tuku dorkar toto tuku jaiga nibe
        children: [
          // Drag Handle (Dekhte sundor lage)
          SizedBox(height: 12.h),
          Container(
            width: 50.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),

          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Add Your Payment Information",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 25.h),

                  const FieldLabel(text: "Select Card"),
                  CustomMultiSelectDropdown(
                    items: categoryList,
                    hint: "Select saved card",
                  ),

                  SizedBox(height: 20.h),

                  const FieldLabel(text: "Card information"),
                  CommonInputField(
                    hint: "Card number",
                    prefixIcon: Icons.credit_card,
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(child: CommonInputField(hint: "MM/YY")),
                      SizedBox(width: 15.w),
                      Expanded(child: CommonInputField(hint: "CVC")),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  const FieldLabel(text: "Billing address"),
                  CustomMultiSelectDropdown(
                    items: categoryList,
                    hint: "53 San Jacinto Street, Houston, TX, USA",
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    "By providing your card information, you allow Kenkeputa Inc to charge your card for future payments in accordance with their terms.",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 30.h),

                  PrimaryButton(
                      title: "Confirm & Pay",
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteName.paymentConfirmationScreen
                        );
                      }
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}