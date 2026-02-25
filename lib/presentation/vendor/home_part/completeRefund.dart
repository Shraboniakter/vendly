import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteRefund extends StatelessWidget {
  const CompleteRefund({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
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
                      'Complete Refund',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
            
                Container(
                  height: 185.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffF6F8FA),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      Image.asset('assets/images/completeRefund.png'),
                      SizedBox(height: 20.h),
            
                      Text(
                        'Refund Completed',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
            
                      Text(
                        'Dec 24, 2025, 10:30 AM',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff777980),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffE9E9EA)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      Text(
                        'Total Refund',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Color(0xff777980),
                        ),
                      ),
                      Text(
                        '\$100.00',
                        style: TextStyle(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
            
                      SizedBox(height: 8.h),
                      Container(
                        height: 27.h,
                        width: 101.w,
                        decoration: BoxDecoration(
                          color: Color(0xffEAE3FB),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: Text(
                            'Completed',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Divider(color: Color(0xffE9E9EA)),
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          SizedBox(width: 20.w),
                          Text(
                            'Payment Method',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff777980),
                            ),
                          ),
                          SizedBox(width: 59.w),
                          Image.asset('assets/icons/gellery.png'),
                          SizedBox(width: 8.w),
                          Text(
                            'Visa.... 9846',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff4A4C56),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 18.h),
                      Row(
                        children: [
                          SizedBox(width: 20.w),
                          Text(
                            'Transaction ID',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xff777980),
                            ),
                          ),
                          SizedBox(width: 75.w),
            
                          Text(
                            '#JV-16844',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff777980),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Image.asset('assets/icons/copyButton.png'),
                        ],
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Container(
                  height: 52.h,
                  decoration: BoxDecoration(
                    color: Color(0xffF6F8FA),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 12.w),
                      Image.asset('assets/icons/warning.png'),
                      Text(
                        'The funds have been sent to your original payment\n method. No further action is needed.',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Color(0xff4A4C56),
                        ),
                      ),
                      SizedBox(height: 12.h),
                    ],
                  ),
                ),
            
                SizedBox(height: 32.h),
                Container(
                  width: double.infinity,
                  height: 50.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff795FF4),
                        Color(0xff8F6CFD),
                        Color(0xff8E5EF3),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(1.5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24.r),
                          ),
                        ),
                        child: ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [
                              Color(0xff795FF4),
                              Color(0xff8F6CFD),
                              Color(0xff8E5EF3),
                            ],
                          ).createShader(bounds),
                          child: Center(
                            child: Text(
                              'Back to Home',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                PrimaryButton(title: 'Download Receipt', onTap: () {}),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
