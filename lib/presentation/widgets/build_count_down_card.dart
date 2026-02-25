
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildCountdownCard() {
  return Container(
    padding: EdgeInsets.all(20.r),
    decoration: BoxDecoration(
      color: const Color(0xFFE9F2F2),
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Column(
      children: [
        Text(
          "Wedding Event",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month, size: 16.sp, color: Colors.black54),
            Text(
              " Jan 24, 2026  ",
              style: TextStyle(fontSize: 13.sp, color: Colors.black54),
            ),
            Icon(Icons.location_on, size: 16.sp, color: Colors.black54),
            Text(
              " San Francisco, CA",
              style: TextStyle(fontSize: 13.sp, color: Colors.black54),
            ),
          ],
        ),
        SizedBox(height: 15.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            timeUnit("14", "Days"),
            timeUnit("06", "Hrs"),
            timeUnit("30", "Min"),
            timeUnit("00", "Sec"),
          ],
        ),
      ],
    ),
  );
}

Widget timeUnit(String value, String unit) {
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
          value,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF7B61FF),
          ),
        ),
        Text(
          unit,
          style: TextStyle(fontSize: 12.sp, color: Colors.black54),
        ),
      ],
    ),
  );
}
