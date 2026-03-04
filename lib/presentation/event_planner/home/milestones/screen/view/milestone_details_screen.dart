<<<<<<< HEAD

=======
// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
>>>>>>> main
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/primary_button.dart';

class MilestoneDetailsScreen extends StatelessWidget {
  const MilestoneDetailsScreen({super.key});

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
          "Milestone Details",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),

        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 10.h),

            _buildCountdownHeader(),
            SizedBox(height: 25.h),

            _buildDetailCard(
              context,
              title: "Catering",
              icon: Icons.restaurant,
              price: "\$1900",
              guests: "100 Guests",
              time: "01 PM - 03 PM",
              items: [
                "Creamy mushroom velouté",
                "Classic caesar royale",
                "Herb-roasted chicken supreme",
                "Garlic & butter naan...",
              ],
            ),

            _buildDetailCard(
              context,
              title: "Decoration",
              icon: Icons.celebration_outlined,
              price: "\$1900",
              guests: "100 Guests",
              time: "01 PM - 03 PM",
              extraInfo: "Balloon Decor",
              items: [
                "Stage / Backdrop",
                "Entrance Gate",
                "Table Decor",
                "Lighting...",
              ],
            ),

            _buildDetailCard(
              context,
              title: "Photography",
              icon: Icons.camera_alt_outlined,
              price: "\$1900",
              guests: "2 Photographers",
              time: "01 PM - 03 PM",
              items: [],
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildCountdownHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F8F7),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Wedding Event",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 14.sp, color: Colors.grey),
              Text(
                " Jan 24, 2026  ",
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
              Icon(Icons.location_on_outlined, size: 14.sp, color: Colors.grey),
              Text(
                " San Francisco, CA",
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _timerBox("14", "Days"),
              _timerBox("06", "Hrs"),
              _timerBox("30", "Min"),
              _timerBox("00", "Sec"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timerBox(String val, String unit) {
    return Container(
      width: 65.w,
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Text(
            val,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF8B66FF),
            ),
          ),
          Text(
            unit,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(
      BuildContext context,{
    required String title,
    required IconData icon,
    required String price,
    required String guests,
    required String time,
    String? extraInfo,
    required List<String> items,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF8B66FF), size: 22.sp),
              SizedBox(width: 10.w),
              Text(
                title,
                style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          Wrap(
            spacing: 15.w,
            runSpacing: 8.h,
            children: [
              _metaItem(Icons.calendar_today, "Jan 22, 2026"),
              _metaItem(Icons.payments_outlined, price),
              _metaItem(Icons.location_on_outlined, "San Francisco, CA"),
              _metaItem(Icons.people_outline, guests),
              if (extraInfo != null) _metaItem(Icons.grid_view, extraInfo),
              _metaItem(Icons.access_time, time),
            ],
          ),

          if (items.isNotEmpty) ...[
            SizedBox(height: 15.h),
            ...items.map(
                  (item) => Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.list,
                      size: 14.sp,
                      color: const Color(0xFF8B66FF),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      item,
                      style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "Show More",
                style: TextStyle(
                  color: const Color(0xFF8B66FF),
                  fontSize: 13.sp,
                ),
              ),
            ),
          ],

          SizedBox(height: 10.h),

          PrimaryButton(title: "Find Vendor", onTap: () {
            Navigator.pushNamed(
              context,
              RouteName.findVendorsScreen
            );
          }),
        ],
      ),
    );
  }

  Widget _metaItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.sp, color: Colors.grey),
        SizedBox(width: 4.w),
        Text(
          text,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade700),
        ),
      ],
    );
  }
}