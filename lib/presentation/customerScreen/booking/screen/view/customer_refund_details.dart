import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constansts/color_manger.dart';

class CustomerRefundDetails extends StatefulWidget {
  const CustomerRefundDetails({super.key});

  @override
  State<CustomerRefundDetails> createState() => _CustomerRefundDetailsState();
}

class _CustomerRefundDetailsState extends State<CustomerRefundDetails> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection:Axis.vertical,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 48.h,
                        width: 48.w,
                        decoration: BoxDecoration(
                          color: Color(0xffF6F8FA),
                          borderRadius: BorderRadius.circular(120),
                        ),
                        child: Image.asset('assets/icons/arrow.png'),
                      ),
                      SizedBox(width: 55.w),
                      Text(
                        'Refund Details',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
        
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      color: Color(0xffF9FAFB),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(color: Color(0xffE9E9EA)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset('assets/images/clock.png'),
                              SizedBox(width: 4.w),
                              Text(
                                "Processing",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "\$95.00",
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "Refund for Booking #88291 • 24 Dec",
                          style: TextStyle(
                            color: const Color(0xff777980),
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "Refund Summary",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [
        
                        /// Original Charge
                        _buildRow(
                          title: "Original Charge",
                          value: "\$100.00",
                        ),
        
                        Divider(height: 24.h,color:ColorManager.black50,),
        
                        /// Platform Fee
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Platform Fee",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8.w, vertical: 4.h),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Text(
                                    "Non-refundable",
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "-\$5.00",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.red,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
        
                        Divider(height: 24.h,color:ColorManager.black50,),
        
                        /// Refund Method
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Refund Method",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(Icons.credit_card, size: 18.sp),
                                SizedBox(width: 6.w),
                                Text(
                                  "Visa.... 5487",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
        
                        Divider(height: 24.h,color:ColorManager.black50,),
        
                        /// Total Refund
                        _buildRow(
                          title: "Total Refund",
                          value: "\$95.00",
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Text(
                    "Refund Status",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 24.h),
        
                  _buildTimelineItem(
                    title: "Cancel Request",
                    subtitle: "24 Dec, 10:30 AM",
                    isCompleted: true,
                    isLast: false,
                  ),
                  _buildTimelineItem(
                    title: "Vendor Approved Refund",
                    subtitle: "24 Dec, 04:45 PM",
                    isCompleted: true,
                    isLast: false,
                  ),
                  _buildTimelineItem(
                    title: "Money Returned to Bank",
                    subtitle: "Depending on your bank",
                    isCompleted: false,
                    isLast: true,
                  ),
        
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Color(0xffF6F8FA),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Color(0xFF7C4DFF),
                          size: 20.sp,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            "Refunds typically take 1-3 working days to appear on your statement after processing is complete.",
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Color(0xff4A4C56),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
Widget _buildTimelineItem({
  required String title,
  required String subtitle,
  required bool isCompleted,
  required bool isLast,
}) {
  return IntrinsicHeight(
    child: Row(
      children: [
        Column(
          children: [
            isCompleted
                ? _buildGradientCheck()
                : Container(
              height: 24.w,
              width: 24.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xffD9D9D9),
                  width: 2,
                ),
              ),
              child: Center(
                child: Container(
                  height: 8.w,
                  width: 8.w,
                  decoration: const BoxDecoration(
                    color: Color(0xffD9D9D9),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            if (!isLast)
              Expanded(
                child: Container(
                  width: 2.w,
                  color: isCompleted
                      ? const Color(0xFF7C4DFF)
                      : const Color(0xffE6E8EC),
                ),
              ),
          ],
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: isCompleted ? Colors.black : const Color(0xffA5A5AB),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: const Color(0xff777980),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildGradientCheck() {
  return ShaderMask(
    blendMode: BlendMode.srcIn,
    shaderCallback: (Rect bounds) => const LinearGradient(
      colors: [Color(0xFF795FF4), Color(0xFF8F6CFD)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(bounds),
    child: Icon(Icons.check_circle, size: 28.sp),
  );
}
Widget _buildRow({
  required String title,
  required String value,
  bool isBold = false,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: isBold ? 16.sp : 14.sp,
          fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: isBold ? 16.sp : 14.sp,
          fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    ],
  );
}

