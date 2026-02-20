import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../../core/widgets/custom_back_button.dart';
import '../../../../../../core/widgets/primary_button.dart';

class EventCalendarScreen extends StatefulWidget {
  const EventCalendarScreen({super.key});

  @override
  State<EventCalendarScreen> createState() => _EventCalendarScreenState();
}

class _EventCalendarScreenState extends State<EventCalendarScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          "Select Date",
          style: getSemiBold600Style18(color: ColorManager.black700),
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        padding:EdgeInsets.all(20.w),
        child: Column(
          children: [
            PrimaryButton(title:"Continue", onTap:(){
              Navigator.pushNamed(context, RouteName.eventPlannerBookingScreen);

            })
          ],
        ),
      ),
    );
  }
}
