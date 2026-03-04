import 'package:david_nlm_orderid/core/constansts/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../widgets/primary_button.dart';

class RefundRequest extends StatelessWidget {
  const RefundRequest({super.key});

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
                      'Refund Request',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Container(
                  height: 27.h,
                  width: 133.w,
                  decoration: BoxDecoration(
                    color: Color(0xffD2D2D5),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 15.w),
                      Image.asset('assets/images/clock.png'),
                      Text(
                        ' Pending Review',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0x0ff6F8FA),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 16.w),
                      Image.asset('assets/images/refundProfile.png'),

                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sarah Grace',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          Text(
                            'Wedding Photography',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Color(0xff4A4C56),
                            ),
                          ),
                          Text(
                            'Cancel request time: 24 Dec, 10:30 AM',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Color(0xff4A4C56),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),
                Text(
                  'Reason For Request',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 12.h),

                Container(
                  height: 108,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffF6F8FA),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    '"Unfortunately, I have to cancel because I found another vendor who specializes in the specific for wedding photography that I was looking for. Sorry for the inconvenience!"',
                    style: TextStyle(fontSize: 14.sp, color: Color(0xff777980)),
                  ),
                ),
                SizedBox(height: 20.h),

                Text(
                  'Reason For Cancellation',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12.h),

                Container(
                  height: 56.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffF6F8FA)),
                    borderRadius: BorderRadius.circular(120.r),
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Partially Refund',
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Color(0xff4A4C56),
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                Container(
                  height: 56.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffF6F8FA)),
                    borderRadius: BorderRadius.circular(120.r),
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Write note for reason...',
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Color(0xff4A4C56),
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  'Refund Summary',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffE9E9EA)),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Original Charge',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff777980),
                              ),
                            ),
                            Text(
                              '\$100.00',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Divider(),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Platform Fee',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff777980),
                              ),
                            ),
                            Text(
                              '-\$5.00',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Divider(),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Refund Method',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff777980),
                              ),
                            ),
                            Text(
                              'Visa.... 5487',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Divider(),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Refund',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Color(0xff777980),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '\$95.00',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24.h),
                Container(
                  height: 50.h,
                  width: double.infinity,
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    gradient: ColorManager.primaryGradient,
                    borderRadius: BorderRadius.circular(120.r),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(120.r),
                    ),
                    child: Center(
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (Rect bounds) {
                          return ColorManager.primaryGradient.createShader(
                            bounds,
                          );
                        },
                        child: Text(
                          'Reject',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                PrimaryButton(title: 'Approve', onTap: () {}),

                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
