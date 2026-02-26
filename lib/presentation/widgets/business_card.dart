import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BusinessCard extends StatelessWidget {
  const BusinessCard({super.key, required this.image, required this.title, required this.subTitle ,required this.third,});
  final String image;
  final String title;
  final String subTitle;
  final String third;



  @override
  Widget build(BuildContext context) {
    return Container(height: 432.h,
        decoration: BoxDecoration(
            border: Border.all(color: Color(0xffE9E9EA)),
            borderRadius: BorderRadius.circular(12)),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 8.h,),
            Center(child: Image.asset(image)),
            SizedBox(height: 12.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w500),),
                Container(height: 23.h,
                  width: 59.w,
                  decoration: BoxDecoration(
                      color: Color(0xffD3F4EF),
                      borderRadius: BorderRadius.circular(12.r)),
                  child: Center(child: Text('Active',style: TextStyle(fontSize: 11.sp,color: Color(0xff116557)),)),
                )
              ],),
            SizedBox(height: 12.h,),
            Container(height: 23.h,
              width: 132.w,
              decoration: BoxDecoration(
                  color: Color(0xffECEFF3),
                  borderRadius: BorderRadius.circular(12.r)),
              child: Center(child: Text(subTitle,style: TextStyle(fontSize: 10.sp,color: Color(0xff4A4C56)),)),
            ),
            SizedBox(height: 16.h,),
            Text(third,style: TextStyle(fontSize: 14,color: Color(0xff777980)),),
            Divider(color: Color(0xffE9E9EA),),

            SizedBox(height: 16.h,),
            Row(children: [
              Image.asset('assets/images/star.png'),
              Text('4.6 (124)',style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w500),),

              SizedBox(width: 32.w,),
              Image.asset('assets/icons/calendar.png'),
              Text('20 Bookings (this month)',style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w500),)
            ],),
            SizedBox(height: 16.5.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(height: 43.h,
                  width: 149.w,
                  decoration: BoxDecoration(
                      border: Border.all(color: Color(0xffF7B1B8)),
                      borderRadius: BorderRadius.circular(120.r)),
                  child: Center(child: Text('Delete',style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w500,color: Color(0xffB02E3A)),)),

                ),
                Container(height: 43.h,
                  width: 149.w,
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xff795FF4),
                            Color(0xff8F6CFD),
                            Color(0xff8E5EF3),
                          ]),
                      borderRadius: BorderRadius.circular(120.r)),
                  child: Center(child: Text('Edit',style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.w500,color: Colors.white),)),

                ),



              ],)

          ],)
    );
  }
}
