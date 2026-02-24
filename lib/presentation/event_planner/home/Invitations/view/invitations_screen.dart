import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';

import '../../../../../core/route/route_name.dart';

class InvitationsScreen extends StatelessWidget {
  const InvitationsScreen({super.key});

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
          "Invitations",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 18.sp,
          ),
        ),

        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          _buildInvitationCard(
            context,
            vendorName: "Gourmet Bites Catering",
            role: "Event Planner",
            eventName: "Wedding Ceremony",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
          ),
          SizedBox(height: 15.h),
          _buildInvitationCard(
            context,
            vendorName: "Royal Bloom Decor",
            role: "Event Planner",
            eventName: "Birthday Celebration",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
          ),
          SizedBox(height: 15.h),
          _buildInvitationCard(
            context,
            vendorName: "Royal Bloom Decor",
            role: "Event Planner",
            eventName: "Birthday Celebration",
            date: "Sat, 24 Jan 2025",
            time: "02:00 PM - 06:00 PM",
            location: "San Francisco, CA",
          ),
        ],
      ),
    );
  }

  Widget _buildInvitationCard(
      BuildContext context,{
    required String vendorName,
    required String role,
    required String eventName,
    required String date,
    required String time,
    required String location,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50.r),
                child: Container(
                  width: 50.w,
                  height: 50.w,
                  color: Colors.grey[300],
                  child: Image.asset(
                    'assets/images/Imagepi.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendorName,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    role,
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20.h),

          Text(
            eventName,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12.h),

          Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 16.sp,
                color: Colors.black87,
              ),
              SizedBox(width: 8.w),
              Text(
                "$date  •  $time",
                style: TextStyle(fontSize: 13.sp, color: Colors.black87),
              ),
            ],
          ),
          SizedBox(height: 8.h),

          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18.sp,
                color: Colors.black87,
              ),
              SizedBox(width: 8.w),
              Text(
                location,
                style: TextStyle(fontSize: 13.sp, color: Colors.black87),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          PrimaryButton(title: "Cancel Invite", onTap: () {
            Navigator.pushNamed(
              context,
              RouteName.invitations2ndScreen
            );
          },
         ),
        ],
      ),
    );
  }
}
