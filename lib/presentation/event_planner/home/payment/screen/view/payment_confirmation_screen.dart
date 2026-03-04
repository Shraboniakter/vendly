// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/primary_button.dart';


class PaymentConfirmationScreen extends StatelessWidget {
  const PaymentConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.all(8.r),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFF6F7F9),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black, size: 20.sp),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          "Confirmation",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18.sp),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 20.h),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 35.r,
                    backgroundColor: const Color(0xFF8B66FF).withOpacity(0.1),
                    child: Icon(Icons.check_circle, color: const Color(0xFF8B66FF), size: 50.sp),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    "Booking Confirmed",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "We've notified Event planner and secured your date. Here is your receipt.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total Paid", style: TextStyle(fontSize: 13.sp, color: Colors.grey[600])),
                  SizedBox(height: 4.h),
                  Text(
                    "\$30,000.00",
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
                  ),
                  const Divider(height: 30),
                  Text("Payment Details", style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold)),
                  SizedBox(height: 15.h),
                  _buildReceiptRow("Payment for", "Advance Deposit (30%)"),
                  _buildReceiptRow("Date & Time", "Sat, 24 Jan 2025, 10:48 AM"),
                  _buildReceiptRow("Payment method", "Visa.... 5487"),
                  _buildReceiptRow("Transaction ID", "#TRX-882910"),
                ],
              ),
            ),

            const Spacer(),


            PrimaryButton(
              title: "Back to Home",
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RouteName.milestonesPaymentScreen
                );


              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildReceiptRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 13.sp, color: Colors.grey[600])),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}