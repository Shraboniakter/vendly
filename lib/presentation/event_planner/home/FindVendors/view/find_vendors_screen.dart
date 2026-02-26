// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/custom_outlined_button.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/route/route_name.dart';

class FindVendorsScreen extends StatefulWidget {
  const FindVendorsScreen({super.key});

  @override
  State<FindVendorsScreen> createState() => _FindVendorsScreenState();
}

class _FindVendorsScreenState extends State<FindVendorsScreen> {
  final List<Map<String, dynamic>> vendors = [
    {
      "name": "Gourmet Bites Catering",
      "rating": "4.6",
      "reviews": "124",
      "price": "2000",
      "status": "Available Jan 24",
      "isSelected": true,
    },
    {
      "name": "Royal Bloom Decor",
      "rating": "4.6",
      "reviews": "124",
      "price": "2200",
      "status": "Available Jan 24",
      "isSelected": true,
    },
    {
      "name": "Capture The Moment",
      "rating": "4.6",
      "reviews": "124",
      "price": "1200",
      "status": "Booked Jan 24",
      "isSelected": false,
    },
    {
      "name": "SoundMax DJ Services",
      "rating": "4.6",
      "reviews": "124",
      "price": "1500",
      "status": "Booked Jan 24",
      "isSelected": false,
    },
    {
      "name": "Jose Villa (CA)",
      "rating": "4.6",
      "reviews": "124",
      "price": "1900",
      "status": "Available Jan 24",
      "isSelected": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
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
          "Find Vendors",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),

        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(
                  color: const Color(0xFF8B66FF).withOpacity(0.5),
                ),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for vendors...",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Colors.grey, size: 22.sp),
                  suffixIcon: Icon(
                    Icons.tune,
                    color: Colors.black54,
                    size: 20.sp,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              itemCount: vendors.length,
              itemBuilder: (context, index) {
                return _buildVendorCard(index);
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                PrimaryButton(
                  title: "Send invitation",
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.invitationsScreen);
                  },
                ),

                SizedBox(height: 12.h),
                CustomOutlinedButton(text: "Invited", onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVendorCard(int index) {
    final vendor = vendors[index];
    bool isBooked = vendor['status'].contains("Booked");

    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              width: 75.w,
              height: 75.w,
              color: Colors.grey[300],
              child: Image.asset('assets/images/Image.png', fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vendor['name'],
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 14.sp),
                    Text(
                      " ${vendor['rating']} (${vendor['reviews']}) • \$${vendor['price']}",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  vendor['status'],
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: isBooked ? Colors.redAccent : Colors.teal,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              setState(() {
                vendors[index]['isSelected'] = !vendors[index]['isSelected'];
              });
            },
            child: Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: vendor['isSelected']
                    ? const Color(0xFF8B66FF)
                    : Colors.white,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: vendor['isSelected']
                      ? const Color(0xFF8B66FF)
                      : Colors.grey.shade300,
                ),
              ),
              child: vendor['isSelected']
                  ? Icon(Icons.check, size: 16.sp, color: Colors.white)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
