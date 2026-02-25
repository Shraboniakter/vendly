import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../widgets/primary_button.dart';

class RequestBooking extends StatefulWidget {
  const RequestBooking({super.key});

  @override
  State<RequestBooking> createState() => _RequestBookingState();
}

class _RequestBookingState extends State<RequestBooking> {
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
                child: Column(
                  children: [
                    Row(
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
                                Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 16.sp,
                                ),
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
                    SizedBox(height: 12.h),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xffF6F8FA),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 12.w),
                          Image.asset('assets/images/doctor.png'),
                          SizedBox(width: 8.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Robert Fox',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Pending Booking',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.deepPurpleAccent,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 100.w),
                          Image.asset('assets/images/star.png'),
                          Text(
                            '4.5',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Color(0xff777980),
                            ),
                          ),
                        ],
                      ),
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
                      "Your Service",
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
                    _priceDetails("Deposit Amount", "\$20.00"),
                    _priceDetails("Due Final Amount", "\$105.00"),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Promo',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff777980),
                ),
              ),

              Container(
                height: 52.h,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Icon(
                      Icons.hd_rounded,
                      color: Colors.deepPurpleAccent,
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'gp6544142',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              PrimaryButton(title: 'Send Agreement', onTap: () {}),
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
                            'Decline',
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
              SizedBox(height: 20.h),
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
