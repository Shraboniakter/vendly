import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/route/route_name.dart';
import '../../../../widgets/primary_button.dart';

class ServiceContractScreen extends StatefulWidget {
  const ServiceContractScreen({super.key});

  @override
  State<ServiceContractScreen> createState() => _ServiceContractScreenState();
}

class _ServiceContractScreenState extends State<ServiceContractScreen> {
  bool isAgreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7B61FF),
      body: Column(
        children: [
          SizedBox(height: 60.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                Text(
                  "Service Contract",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Please review and accept the\n contract to continue your booking",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30.h),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.r),
                  topRight: Radius.circular(30.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle("Purpose of this contract"),
                    SizedBox(height: 8.h),
                    Text(
                      "Assigned contracts exist to:",
                      style: TextStyle(fontSize: 14.sp, color: Colors.black87),
                    ),
                    SizedBox(height: 12.h),
                    _checkItem("Protect vendors by confirming serious booking"),
                    _checkItem("Define cancellation and refund rules upfront"),
                    _checkItem(
                      "Reduce disputes between customers and service providers",
                    ),
                    _checkItem(
                      "Establish legally binding expectations for both parties",
                    ),

                    SizedBox(height: 24.h),
                    _sectionTitle("Cancellation & Refund Rules"),
                    SizedBox(height: 12.h),

                    _ruleBox("Customer Cancellations:", [
                      "Cancellations within the vendor's allowed cancellation period may be partially refundable.",
                      "Late cancellations or no-shows are non-refundable.",
                    ]),

                    SizedBox(height: 16.h),
                    _ruleBox("Vendor Cancellations:", [
                      "The customer will receive a full refund of the paid deposit.",
                      "The vendor may be subject to platform penalties.",
                    ]),

                    SizedBox(height: 24.h),
                    _sectionTitle("Refund Processing"),
                    SizedBox(height: 12.h),
                    _ruleBox("", [
                      "Approved refunds will be returned to the original payment method.",
                      "Refund processing may take 5–10 business days, depending on the payment provider.",
                    ]),

                    SizedBox(height: 30.h),

                    Row(
                      children: [
                        Checkbox(
                          value: isAgreed,
                          activeColor: const Color(0xFF7B61FF),
                          onChanged: (value) {
                            setState(() {
                              isAgreed = value!;
                            });
                          },
                        ),
                        Expanded(
                          child: Text(
                            "I have read and agree to the service contract",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),

                    PrimaryButton(
                      title: "Accept and Continue",
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteName.milestonesUpdateScreen,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _checkItem(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 18.sp,
            color: const Color(0xFF7B61FF),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13.sp, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ruleBox(String title, List<String> rules) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                title,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ...rules.map(
            (rule) => Padding(
              padding: EdgeInsets.only(bottom: 6.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 16.sp,
                    color: const Color(0xFF7B61FF).withOpacity(0.6),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      rule,
                      style: TextStyle(fontSize: 12.sp, color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
