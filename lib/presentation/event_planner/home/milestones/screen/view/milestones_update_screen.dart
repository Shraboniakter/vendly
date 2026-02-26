// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/build_count_down_card.dart';

class MilestonesUpdateScreen extends StatelessWidget {
  const MilestonesUpdateScreen({super.key});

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
          "Milestones Update",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            buildCountdownCard(),

            SizedBox(height: 20.h),

            InkWell(
              onTap: (){
                Navigator.pushNamed(
                  context,
                  RouteName.milestonesTimelineScreen
                );
              },
              child: _buildServiceCard(
                title: "Gourmet Bites Catering",
                subtitle: "Catering Services",
                imagePath: 'assets/images/Imagepi.png',
                items: [
                  "Creamy mushroom velouté",
                  "Classic caesar royale",
                  "Herb-roasted chicken supreme",
                ],
              ),
            ),

            SizedBox(height: 15.h),

            _buildServiceCard(
              title: "Royal Bloom Decor",
              subtitle: "Decoration",
              imagePath: 'assets/images/Imagepi.png',
              items: ["Stage / Backdrop", "Entrance Gate", "Table Decor"],
              extraInfo: "Balloon Decor",
            ),

            SizedBox(height: 15.h),

            _buildServiceCard(
              title: "Jose Villa (CA)",
              subtitle: "Photography Studio",
              imagePath: 'assets/images/Imagepi.png',
              isPhotography: true,
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }


  Widget _buildServiceCard({
    required String title,
    required String subtitle,
    required String imagePath,
    List<String>? items,
    String? extraInfo,
    bool isPhotography = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.black12.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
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
              CircleAvatar(
                radius: 25.r,
                backgroundImage: AssetImage(imagePath),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 13.sp, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFD1F3E9),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  "• Complete",
                  style: TextStyle(
                    color: const Color(0xFF00A37B),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),

          _infoLine(Icons.calendar_today, "Jan 22, 2026  •  \$1900"),
          _infoLine(
            Icons.location_on_outlined,
            "San Francisco, CA  •  ${isPhotography ? "3 Photographers" : "100 Guests"}",
          ),

          if (!isPhotography) ...[
            _infoLine(
              Icons.access_time,
              extraInfo != null
                  ? "$extraInfo  •  01 PM - 03 PM"
                  : "01 PM - 03 PM",
            ),
            SizedBox(height: 10.h),
            if (items != null)
              ...items.map(
                (item) => Padding(
                  padding: EdgeInsets.only(bottom: 4.h),
                  child: Row(
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        size: 14.sp,
                        color: const Color(0xFF7B61FF),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        item,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ] else
            _infoLine(Icons.access_time, "01 PM - 03 PM  •  01 PM - 03 PM"),
        ],
      ),
    );
  }

  Widget _infoLine(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        children: [
          Icon(icon, size: 16.sp, color: Colors.black54),
          SizedBox(width: 8.w),
          Text(
            text,
            style: TextStyle(fontSize: 13.sp, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
