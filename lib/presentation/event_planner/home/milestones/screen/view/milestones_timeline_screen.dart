// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/build_count_down_card.dart';

class MilestonesTimelineScreen extends StatelessWidget {
  const MilestonesTimelineScreen({super.key});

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
          "Milestones",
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

            SizedBox(height: 30.h),

            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildTimelineItem(
                  context:context,
                  title: "Catering",
                  status: "Completed",
                  statusColor: const Color(0xFF00A37B),
                  statusBg: const Color(0xFFD1F3E9),
                  isLast: false,
                  isCompleted: true,
                  vendorName: "Jose Villa (CA)",
                ),
                _buildTimelineItem(
                  context:context,
                  title: "Decoration",
                  status: "In Progress",
                  statusColor: Colors.orange,
                  statusBg: const Color(0xFFFEF7E6),
                  isLast: false,
                  isCompleted: false,
                  vendorName: "Jose Villa (CA)",
                ),
                _buildTimelineItem(
                  context:context,
                  title: "Photography",
                  status: "In Progress",
                  statusColor: Colors.orange,
                  statusBg: const Color(0xFFFEF7E6),
                  isLast: true,
                  isCompleted: false,
                  vendorName: "Jose Villa (CA)",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem({
    required BuildContext context,
    required String title,
    required String status,
    required Color statusColor,
    required Color statusBg,
    required bool isLast,
    required bool isCompleted,
    required String vendorName,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 30.w,
                height: 30.w,
                decoration: BoxDecoration(
                  color: isCompleted ? const Color(0xFF7B61FF) : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isCompleted
                        ? Colors.transparent
                        : Colors.grey.shade300,
                    width: 2,
                  ),
                ),
                child: isCompleted
                    ? Icon(Icons.check, size: 18.sp, color: Colors.white)
                    : (status == "In Progress"
                          ? Icon(
                              Icons.circle,
                              size: 12.sp,
                              color: const Color(0xFF7B61FF),
                            )
                          : null),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.w,
                    color: isCompleted
                        ? const Color(0xFF7B61FF)
                        : Colors.grey.shade200,
                  ),
                ),
            ],
          ),
          SizedBox(width: 15.w),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 25.h),
              child: Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: Colors.black12.withOpacity(0.05)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: statusBg,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    _infoRow(
                      Icons.calendar_today,
                      "Jan 22, 2026 • 01 PM - 03 PM",
                    ),
                    _infoRow(Icons.location_on_outlined, "San Francisco, CA"),
                    SizedBox(height: 12.h),

                    Container(
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F7F9),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18.r,
                            backgroundImage: AssetImage(
                              "assets/images/Ellipse 1.png",
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Vendor-$vendorName",
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "Assigned",
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const Spacer(),
                                    Icon(
                                      Icons.star,
                                      size: 12.sp,
                                      color: Colors.orange,
                                    ),
                                    Text(
                                      " 4.5",
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10.w),
                          _iconButton(Icons.phone_outlined),
                          SizedBox(width: 8.w),
                          InkWell(
                            onTap: (){
                              Navigator.pushNamed(
                                context,
                                RouteName.createGroupScreen
                              );
                            },
                              child: _iconButton(Icons.chat_bubble_outline,)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          Icon(icon, size: 14.sp, color: Colors.black54),
          SizedBox(width: 6.w),
          Text(
            text,
            style: TextStyle(fontSize: 12.sp, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF7B61FF).withOpacity(0.2)),
      ),
      child: Icon(icon, size: 16.sp, color: const Color(0xFF7B61FF)),
    );
  }
}
