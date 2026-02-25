import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/primary_button.dart';

class ReviewContract extends StatefulWidget {
  const ReviewContract({super.key});

  @override
  State<ReviewContract> createState() => _ReviewContractState();
}

class _ReviewContractState extends State<ReviewContract> {
  bool _isConfirmed = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  SizedBox(width: 60.w),
                  Text(
                    'Review Contract',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Row(
                  children: [
                    Image.asset('assets/images/Image.png'),
                    SizedBox(width: 15.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Wedding Photography',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                        Text(
                          'Vendor-Jose Villa (CA)',
                          style: TextStyle(fontSize: 13.sp),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16.sp),
                            Text(
                              ' 4.5  |  (120 Reviews)',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Booking Summary",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 15.h),
                    _bookingDetails(
                      Icons.apps,
                      "Services",
                      "Wedding Photography",
                    ),
                    _bookingDetails(
                      Icons.storefront,
                      "Vendor",
                      "Jose Villa (CA)",
                    ),
                    _bookingDetails(Icons.grid_view, "Type", "At Home"),
                    _bookingDetails(
                      Icons.location_on_outlined,
                      "Service address",
                      "53 San Jacinto Stree...",
                    ),
                    _bookingDetails(
                      Icons.calendar_today_outlined,
                      "Dates",
                      "Wed, 31 Dec 2025",
                    ),
                    _bookingDetails(
                      Icons.access_time,
                      "Time",
                      "09:00 AM-12:00 PM",
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: const Divider(height: 1, color: Colors.grey),
                    ),

                    Text(
                      "Price Details",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 15.h),
                    _priceDetails("Total Price", "\$100.00"),
                    _priceDetails("Deposit Amount", "\$30.00"),
                    _priceDetails("Due Final Amount", "\$70.00"),
                  ],
                ),
              ),

              SizedBox(height: 20.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffF6F8FA),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 8.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            Image.asset('assets/images/PDF.png'),
                            SizedBox(width: 10.w),
                            Text(
                              "View Full Contract",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff4A4C56),
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16.sp,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 8.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Container(
                        width: double.infinity,
                        height: 100.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: Image.asset('assets/images/signature.png'),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 24.h,
                    width: 24.w,
                    child: Checkbox(
                      value: _isConfirmed,
                      activeColor: const Color(0xFF7B61FF),
                      onChanged: (val) => setState(() => _isConfirmed = val!),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      "I confirm that I have reviewed all booking details and confirm this booking",
                      style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),

PrimaryButton(title: 'Approve', onTap: (){}),
              SizedBox(height: 20.h),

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
                            'Saved Changes',
                            style: TextStyle(
                              color: Colors
                                  .white,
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
SizedBox(height: 20.h,)
            ],
          ),
        ),
      ),
    );
  }

  Widget _bookingDetails(IconData icon, String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: Colors.grey[600]),
          SizedBox(width: 10.w),
          Text(
            title,
            style: TextStyle(color: Colors.grey[700], fontSize: 13.sp),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 13.sp,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceDetails(String title, String price) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.grey[700], fontSize: 14.sp),
          ),
          Text(
            price,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
