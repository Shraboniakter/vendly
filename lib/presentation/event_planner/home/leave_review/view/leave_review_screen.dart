import 'package:david_nlm_orderid/presentation/widgets/custom_outlined_button.dart';
import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeaveReviewScreen extends StatefulWidget {
  const LeaveReviewScreen({super.key});

  @override
  State<LeaveReviewScreen> createState() => _LeaveReviewScreenState();
}

class _LeaveReviewScreenState extends State<LeaveReviewScreen> {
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
        title: Text(
          "Leave a Review",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),

                  _buildEventSummaryCard(),

                  SizedBox(height: 25.h),
                  Text(
                    "Rate Your Vendors",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15.h),


                  _buildVendorReviewTile(
                    name: "Gourmet Bites Catering",
                    type: "Catering Services",
                    image: "assets/images/Ellipse 1.png",
                    initialRating: 5,
                  ),
                  _buildVendorReviewTile(
                    name: "Royal Bloom Decor",
                    type: "Decoration",
                    image: "assets/images/Ellipse 1.png",
                    initialRating: 4,
                  ),
                  _buildVendorReviewTile(
                    name: "Jose Villa (CA)",
                    type: "Photography Studio",
                    image: "assets/images/Ellipse 1.png",
                    initialRating: 3,
                  ),
                ],
              ),
            ),
          ),


          _buildBottomButtons(),
        ],
      ),
    );
  }


  Widget _buildEventSummaryCard() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.asset("assets/images/Image.png", fit: BoxFit.cover),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Wedding Ceremony", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 14.sp, color: Colors.grey),
                    Text(" San Francisco, CA", style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                  ],
                ),
                SizedBox(height: 4.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_month_outlined, size: 14.sp, color: Colors.grey),
                        Text(" Jan 24, 2026", style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(color: const Color(0xFFD1F3E9), borderRadius: BorderRadius.circular(20.r)),
                      child: Text("Completed", style: TextStyle(color: const Color(0xFF00A37B), fontSize: 10.sp, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildVendorReviewTile({required String name, required String type, required String image, required int initialRating}) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(15.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 25.r, backgroundImage: AssetImage(image)),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
                  Text(type, style: TextStyle(color: Colors.grey, fontSize: 13.sp)),
                ],
              ),
            ],
          ),
          SizedBox(height: 15.h),

          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < initialRating ? Icons.star_rounded : Icons.star_outline_rounded,
                color: Colors.orange,
                size: 30.sp,
              );
            }),
          ),
          SizedBox(height: 12.h),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(color: const Color(0xFFF6F7F9), borderRadius: BorderRadius.circular(12.r)),
            child: TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Write a quick review (optional)...",
                hintStyle: TextStyle(color: Colors.grey, fontSize: 13.sp),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildBottomButtons() {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(title: "Submit Review", onTap: (){}),

          SizedBox(height: 10.h),
          CustomOutlinedButton(text: "Skip For Now", onTap: (){})

        ],
      ),
    );
  }
}