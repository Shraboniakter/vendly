import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/route/route_name.dart';

class EventSuccessScreen extends StatelessWidget {
  const EventSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Center(
              child:    Image.asset("assets/images/Frame.png"),
            ),

            SizedBox(height: 40.h),


            Text(
              "Event Completed\nSuccessfully",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1.2,
              ),
            ),

            SizedBox(height: 15.h),


            Text(
              "The event was successfully completed as planned, with all milestones achieved",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),

            SizedBox(height: 50.h),
            PrimaryButton(title: "Go Back to Home", onTap: (){
              Navigator.pushNamed(
                  context,
                  RouteName.leaveReviewScreen
              );
            }),


          ],
        ),
      ),
    );
  }
}