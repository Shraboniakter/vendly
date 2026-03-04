// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/custom_outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/confirm_payment_bottom_sheet.dart';
import '../../../../../widgets/primary_button.dart';


class MilestonesPaymentScreen extends StatelessWidget {
  const MilestonesPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: EdgeInsets.all(8.0.r),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFF6F7F9),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: const Text(
          "Milestones",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0.r),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFF6F7F9),
              child: IconButton(
                icon: const Icon(Icons.edit_outlined, color: Colors.black),
                onPressed: () {},
              ),
            ),
          ),
        ],

        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                _buildCountdownHeader(),
                SizedBox(height: 30.h),

                _buildTimelineItem(
                  context: context,
                  title: "Catering",
                  isCompleted: true,
                  isLast: false,
                ),
                _buildTimelineItem(
                  context: context,
                  title: "Decoration",
                  isCompleted: true,
                  isLast: false,
                ),
                _buildTimelineItem(
                  context: context,
                  title: "Photography",
                  isCompleted: false,
                  isLast: true,
                ),
                SizedBox(height: 100.h),
              ],
            ),
          ),

          Positioned(
            bottom: 20.h,
            left: 20.w,
            right: 20.w,
            child: PrimaryButton(
              title: "Payment",
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const ConfirmPaymentBottomSheet(),
                );

              },
            ),
          ),

          Positioned(
            bottom: 90.h,
            right: 20.w,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color(0xFF8B66FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 35),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1).withOpacity(0.5),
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
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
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
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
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

  Widget _buildTimelineItem({
    required BuildContext context,
    required String title,
    required bool isCompleted,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? const Color(0xFF8B66FF)
                      : Colors.grey.shade200,
                  border: isCompleted
                      ? null
                      : Border.all(color: Colors.grey.shade300),
                ),
                child: isCompleted
                    ? Icon(Icons.check, size: 16.sp, color: Colors.white)
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.w,
                    color: isCompleted
                        ? const Color(0xFF8B66FF).withOpacity(0.3)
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
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.r),
                  border: Border.all(color: Colors.grey.shade100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.restaurant,
                          size: 18.sp,
                          color: const Color(0xFF8B66FF),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 12.sp,
                          color: Colors.grey,
                        ),
                        Text(
                          " Jan 22, 2026 ",
                          style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                        ),
                        Icon(
                          Icons.location_on_outlined,
                          size: 12.sp,
                          color: Colors.grey,
                        ),
                        Text(
                          " San Francisco, CA",
                          style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomOutlinedButton(
                            text: "View Details",
                            onTap: () {
                              Navigator.pushNamed(context, RouteName.milestoneDetailsScreen);

                            },
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: PrimaryButton(
                            title: "Find Vendor",
                            onTap: () {},
                          ),
                        ),
                      ],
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
}
