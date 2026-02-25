import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../widgets/primary_button.dart';

class ServiceContract extends StatefulWidget {
  const ServiceContract({super.key});

  @override
  State<ServiceContract> createState() => _ServiceContractState();
}

class _ServiceContractState extends State<ServiceContract> {
  bool _isAgreed = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7B61FF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
              child: Column(
                children: [
                  Text(
                    'Service Contract',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    'Please review and accept the\ncontract to continue your booking',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 13.sp),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25.r),
                    topRight: Radius.circular(25.r),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Payment Schedule",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Container(
                        padding: EdgeInsets.all(15.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade200),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Column(
                          children: [
                            _buildPaymentRow(
                              "Total Amount",
                              "Due upon approval",
                              "\$100.00",
                            ),
                            const Divider(),
                            _buildPaymentRow(
                              "Deposit (30%)",
                              "Due upon approval",
                              "\$30.00",
                            ),
                            const Divider(),
                            _buildPaymentRow(
                              "Final Payment (70%)",
                              "Due upon approval",
                              "\$70.00",
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 25.h),

                      const Text(
                        "Purpose of this contract",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5.h),
                      const Text(
                        "Assigned contracts exist to:",
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      SizedBox(height: 10.h),
                      _buildBulletPoint(
                        "Protect vendors by confirming serious booking",
                      ),
                      _buildBulletPoint(
                        "Define cancellation and refund rules upfront",
                      ),
                      _buildBulletPoint(
                        "Reduce disputes between customers and service providers",
                      ),
                      _buildBulletPoint(
                        "Establish legally binding expectations for both parties",
                      ),

                      SizedBox(height: 25.h),

                      const Text(
                        "Cancellation & Refund Rules",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8FA),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Customer Cancellations:",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            _buildBulletPoint(
                              "Cancellations within the vendor's allowed cancellation period may be partially refundable.",
                            ),
                            _buildBulletPoint(
                              "Late cancellations or no-shows are non-refundable.",
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 15.h),

                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF6F8FA),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Vendor Cancellations:",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            const Text(
                              "If the vendor cancels a confirmed booking:",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            _buildBulletPoint(
                              "The customer will receive a full refund of the paid deposit.",
                            ),
                            _buildBulletPoint(
                              "The vendor may be subject to platform penalties.",
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 25.h),

                      const Text(
                        "Refund Processing",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10.h),
                      _buildBulletPoint(
                        "Approved refunds will be returned to the original payment method.",
                      ),
                      _buildBulletPoint(
                        "Refund processing may take 5-10 business days, depending on the payment provider.",
                      ),

                      SizedBox(height: 30.h),

                      Row(
                        children: [
                          SizedBox(
                            height: 24.h,
                            width: 24.w,
                            child: Checkbox(
                              value: _isAgreed,
                              activeColor: const Color(0xFF7B61FF),
                              onChanged: (val) =>
                                  setState(() => _isAgreed = val!),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          const Expanded(
                            child: Text(
                              "I have read and agree to the service contract",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20.h),
                      PrimaryButton(title: 'Send Agreement', onTap: () {}),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentRow(String title, String sub, String amount) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                sub,
                style: const TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
          Text(
            amount,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: const Color(0xFF7B61FF),
            size: 18.sp,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12.sp, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
