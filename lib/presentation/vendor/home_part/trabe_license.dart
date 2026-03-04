<<<<<<< HEAD:lib/presentation/vendor/home_part/trabeLicense.dart

=======
// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
>>>>>>> main:lib/presentation/vendor/home_part/trabe_license.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/primary_button.dart';

class TradeLicense extends StatelessWidget {
  const TradeLicense({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: Row(
          children: [
            _buildStepIndicator(isActive: true),
            _buildStepIndicator(isActive: false),
            _buildStepIndicator(isActive: false),
            _buildStepIndicator(isActive: false),
            _buildStepIndicator(isActive: false),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),

            Container(
              width: double.infinity,
              height: 180.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FB),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: Icon(
                  Icons.article_outlined,
                  size: 100.sp,
                  color: Colors.deepPurpleAccent.withOpacity(0.4),
                ),
              ),
            ),

            SizedBox(height: 32.h),

            Text(
              "Before take your Trade License photo, please make sure that",
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1.3,
              ),
            ),

            SizedBox(height: 24.h),

            _buildCheckItem("Your Trade License isn't expired"),
            _buildCheckItem("Take a clear photo"),
            _buildCheckItem("Capture you entire ID"),

            const Spacer(),

            PrimaryButton(title: '', onTap: () {}),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator({required bool isActive}) {
    return Expanded(
      child: Container(
        height: 4.h,
        margin: const EdgeInsets.symmetric(horizontal: 3),
        decoration: BoxDecoration(
          color: isActive ? Colors.deepPurpleAccent : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _buildCheckItem(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Icon(Icons.circle, size: 6.sp, color: Colors.black54),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15.sp,
                color: Colors.black87,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
