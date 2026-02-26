// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/presentation/widgets/custom_outlined_button.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/route/route_name.dart';

class InvitationDetailsScreen extends StatelessWidget {
  const InvitationDetailsScreen({super.key});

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
          "Invitation Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF7E6),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.circle, size: 8.sp, color: Colors.orange),
                        SizedBox(width: 6.w),
                        Text("Pending Invitations", style: TextStyle(color: Colors.brown, fontSize: 12.sp, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text("Wedding Ceremony", style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16.h),


                  _buildGridInfo(),

                  SizedBox(height: 20.h),
                  const Divider(color: Colors.black12),
                  SizedBox(height: 10.h),


                  _menuItem("Creamy mushroom velouté"),
                  _menuItem("Classic caesar royale"),
                  _menuItem("Herb-roasted chicken supreme"),
                  Row(
                    children: [
                      _menuItem("Garlic & butter naan..."),
                      Text("Show More", style: TextStyle(color: const Color(0xFF7B61FF), fontSize: 12.sp, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),
            Text("Note", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F9),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "Looking for a full-service planner for our annual charity gala. We need help with the vendor coordination, specifically catering and floral arrangements.",
                style: TextStyle(fontSize: 14.sp, color: Colors.black54, height: 1.5),
              ),
            ),

            SizedBox(height: 24.h),
            Text("Location", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),

            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Image.asset("assets/images/Map.png")

            ),

            SizedBox(height: 30.h),

            _buildActionButtons(context),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }


  Widget _buildGridInfo() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _infoRow(Icons.calendar_month_outlined, "Sat, 24 Jan 2025"),
            SizedBox(width: 10.w),
            _infoRow(Icons.payments_outlined, "\$1900"),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _infoRow(Icons.location_on_outlined, "San Francisco, CA"),
            SizedBox(width: 10.w),
            _infoRow(Icons.people_outline, "100 Guests"),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            _infoRow(Icons.access_time, "01 PM - 03 PM"),
            const Spacer(),
          ],
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18.sp, color: Colors.black54),
          SizedBox(width: 8.w),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(fontSize: 13.sp, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Icon(Icons.restaurant_menu, size: 14.sp, color: const Color(0xFF7B61FF).withOpacity(0.6)),
          SizedBox(width: 8.w),
          Text(title, style: TextStyle(fontSize: 13.sp, color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        PrimaryButton(title: "Accept & Send Contract", onTap:(){
          Navigator.pushNamed(
              context,
              RouteName.serviceContractScreen
          );
        }),

        SizedBox(height: 12.h),
        CustomOutlinedButton(text: "Cancel Invitation", onTap: (){})
,
      ],
    );
  }
}