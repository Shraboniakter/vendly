import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Container(
                      height: 48.h,
                      width: 48.w,
                      decoration: BoxDecoration(
                        color: Color(0xffF6F8FA),
                        borderRadius: BorderRadius.circular(120.r),
                      ),
                      child: Image.asset('assets/images/arrow.png'),
                    ),
                    SizedBox(width: 55.w),
                    Text(
                      'Account Verify',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Container(
                      height: 48.h,
                      width: 48.w,
                      child: Image.asset('assets/images/dashboardP.png'),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                Text(
                  'Analytics',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Container(
                      height: 81.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xff795FF4),
                            Color(0xff8F6CFD),
                            Color(0xff8E5EF3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Total Bookings',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '0',
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 81.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xff795FF4),
                            Color(0xff8F6CFD),
                            Color(0xff8E5EF3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Total Revenue',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "0.00",
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Container(
                      height: 81.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xff795FF4),
                            Color(0xff8F6CFD),
                            Color(0xff8E5EF3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Average Rating',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '0.0',
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 81.h,
                      width: 162.w,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xff795FF4),
                            Color(0xff8F6CFD),
                            Color(0xff8E5EF3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Businesses',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '0',
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                Text(
                  'Bookings By Business',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 114.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffDAE5E5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    children: [
                      Image.asset("assets/images/chart-line.png"),
                      Text(
                        'No data available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff4A4C56),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                Text(
                  'Revenue Monthly',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 114.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffDAE5E5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    children: [
                      Image.asset("assets/images/chart-line.png"),
                      Text(
                        'No data available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff4A4C56),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                Text(
                  'Service Overview',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 114.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffDAE5E5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    children: [
                      Image.asset("assets/images/chart-line.png"),
                      Text(
                        'No data available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff4A4C56),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                Text(
                  'Top Clients ',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 114.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffDAE5E5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),

                  child: Column(
                    children: [
                      Image.asset("assets/images/chart-line.png"),
                      Text(
                        'No data available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff4A4C56),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
