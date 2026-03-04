import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/business_card.dart';

class Business extends StatelessWidget {
  const Business({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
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
                      'Businesses',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),
                Text(
                  'Manage Your Businesses',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'All your businesses are listed here for easy access. Manage services, and handle everything from one',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff777980)),
                ),
                SizedBox(height: 20.h),
                BusinessCard(
                  image: 'assets/images/business.png',
                  title: 'Velvet Glow Parlor',
                  subTitle: 'Beauty & Personal Care',
                  third:
                      'High-end makeup, personalized skincare, and bridal beauty tailored to perfection...',
                ),

                SizedBox(height: 16.h),
                BusinessCard(
                  image: 'assets/images/business2.png',
                  title: 'Peter Lindbergh',
                  subTitle: 'Media Studio & Company',
                  third:
                      'Lindbergh Collective is a full-service media studio specializing in photography, film, and...',
                ),
                SizedBox(height: 16.h),

                BusinessCard(
                  image: 'aassets/images/business3.png',
                  title: 'The Hungry Catering',
                  subTitle: 'Food & Beverage',
                  third:
                      'Peter Lindbergh Media Studio & Company delivers high-end photography, videograph...',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
