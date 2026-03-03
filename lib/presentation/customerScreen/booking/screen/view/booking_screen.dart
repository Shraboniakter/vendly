// ignore_for_file: deprecated_member_use

import 'package:david_nlm_orderid/core/constansts/icon_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/resource/style_manager.dart';

import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_back_button.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int selectedIndex = 0;
  //========== tavBar title
  List<String> tabVarTitle = ["Complete", "Active", "Pending"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text("Booking"),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            // ======================= tabVar ========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(tabVarTitle.length, (index) {
                final isSelected = selectedIndex == index;
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99.r),
                        color: isSelected
                            ? ColorManager.purpleShade
                            : ColorManager.gray,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 10.h,
                      ),
                      child: Text(
                        tabVarTitle[index],
                        style: getMedium500Style16(
                          color: isSelected
                              ? ColorManager.white
                              : ColorManager.black700,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: 10.h),
            selectedIndex == 1
                ? ListView.builder(
                    itemCount: 8,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(top: 16.w),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16.w),
                                  topRight: Radius.circular(16.w),
                                ),
                                color: ColorManager.gray,
                                border: Border.all(
                                  color: Colors.black.withOpacity(0.04),
                                  width: 1,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          IconManager.clock,
                                          height: 16.h,
                                          width: 16.w,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          "Fri, Jun 24",
                                          style: getMedium500Style14(
                                            color: ColorManager.black400,
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        Container(
                                          height: 4.h,
                                          width: 4.w,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: ColorManager.black400,
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          "09:00 AM- 12:00 PM",
                                          style: getMedium500Style14(
                                            color: ColorManager.black400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(16.w),
                                  bottomRight: Radius.circular(16.w),
                                ),
                                color: ColorManager.gray,
                                border: Border.all(
                                  color: Colors.black.withOpacity(0.04),
                                  width: 1,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading: Container(
                                        height: 50.h,
                                        width: 50.w,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                            ),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                      ),
                                      title: Text(
                                        "Willie Kuphal",
                                        style: getSemiBold600Style14(
                                          color: ColorManager.black700,
                                        ),
                                      ),
                                      subtitle: Row(
                                        children: [
                                          SvgPicture.asset(
                                            IconManager.star,
                                            height: 16.h,
                                            width: 16.w,
                                          ),
                                          Text(
                                            "4.6",
                                            style: getSemiBold600Style12(
                                              color: ColorManager.black700,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:(){
                                              Navigator.pushNamed(
                                                context,
                                                RouteName
                                                    .allReviewsScreen,
                                              );
                                            },
                                            child: Text(
                                              "(124 Reviews)",
                                              style: getRegular400Style12(
                                                color: ColorManager.black300,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      trailing: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            "Photography",
                                            style: getMedium500Style12(
                                              color: ColorManager.black300,
                                            ),
                                          ),
                                          Text(
                                            "\$100.00",
                                            style: getSemiBold600Style14(
                                              color: ColorManager.black700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 28.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          alignment: Alignment.center,
                                          width: 145.h,
                                          height: 43.h,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              99.r,
                                            ),
                                            border: Border.all(
                                              width: 1.w,
                                              color: ColorManager.purpleShade,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(12.w),
                                            child: Text(
                                              "Cancel Request",
                                              style: getMedium500Style12(
                                                color: ColorManager.purpleShade,
                                              ),
                                            ),
                                          ),
                                        ),
                                        //  SizedBox(width:12.w),
                                        InkWell(
                                          onTap: () {
                                            Navigator.pushNamed(
                                              context,
                                              RouteName
                                                  .bookingRequestPendingScreen,
                                            );
                                          },
                                          child: Container(
                                            alignment: Alignment.center,
                                            width: 145.h,
                                            height: 43.h,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(99.r),
                                              color: ColorManager.purpleShade,
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(12.w),
                                              child: Text(
                                                "View Details",
                                                style: getMedium500Style12(
                                                  color: ColorManager.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  )
                : SizedBox.shrink(),
            selectedIndex == 0
                ? ListView.builder(
                    itemCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 16.w),
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16.w),
                                      topRight: Radius.circular(16.w),
                                    ),
                                    color: ColorManager.gray,
                                    border: Border.all(
                                      color: Colors.black.withOpacity(0.04),
                                      width: 1,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              IconManager.clock,
                                              height: 16.h,
                                              width: 16.w,
                                            ),
                                            SizedBox(width: 4.w),
                                            Text(
                                              "Fri, Jun 24",
                                              style: getMedium500Style14(
                                                color: ColorManager.black400,
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            Container(
                                              height: 4.h,
                                              width: 4.w,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: ColorManager.black400,
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            Text(
                                              "09:00 AM- 12:00 PM",
                                              style: getMedium500Style14(
                                                color: ColorManager.black400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(16.w),
                                      bottomRight: Radius.circular(16.w),
                                    ),
                                    color: ColorManager.gray,
                                    border: Border.all(
                                      color: Colors.black.withOpacity(0.04),
                                      width: 1,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: Container(
                                            height: 50.h,
                                            width: 50.w,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                                ),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            "Willie Kuphal",
                                            style: getSemiBold600Style14(
                                              color: ColorManager.black700,
                                            ),
                                          ),
                                          subtitle: Row(
                                            children: [
                                              SvgPicture.asset(
                                                IconManager.star,
                                                height: 16.h,
                                                width: 16.w,
                                              ),
                                              Text(
                                                "4.6",
                                                style: getSemiBold600Style12(
                                                  color: ColorManager.black700,
                                                ),
                                              ),
                                              Text(
                                                "(124 Reviews)",
                                                style: getRegular400Style12(
                                                  color: ColorManager.black300,
                                                ),
                                              ),
                                            ],
                                          ),
                                          trailing: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                "Photography",
                                                style: getMedium500Style12(
                                                  color: ColorManager.black300,
                                                ),
                                              ),
                                              Text(
                                                "\$100.00",
                                                style: getSemiBold600Style14(
                                                  color: ColorManager.black700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 28.h),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                              onTap:(){
                                                Navigator.pushNamed(context, RouteName.complaintFile);
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                width: 145.h,
                                                height: 43.h,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(99.r),
                                                  border: Border.all(
                                                    width: 1.w,
                                                    color:
                                                        ColorManager.purpleShade,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(12.w),
                                                  child: Text(
                                                    "Complain",
                                                    style: getMedium500Style12(
                                                      color: ColorManager
                                                          .purpleShade,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            //  SizedBox(width:12.w),
                                            InkWell(
                                              onTap: () {
                                                Navigator.pushNamed(
                                                  context,
                                                  RouteName
                                                      .bookingRequestPendingScreen,
                                                );
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                width: 145.h,
                                                height: 43.h,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        99.r,
                                                      ),
                                                  color:
                                                      ColorManager.purpleShade,
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(12.w),
                                                  child: Text(
                                                    "View Details",
                                                    style: getMedium500Style12(
                                                      color: ColorManager.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 16.w),
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16.w),
                                      topRight: Radius.circular(16.w),
                                    ),
                                    color: ColorManager.gray,
                                    border: Border.all(
                                      color: Colors.black.withOpacity(0.04),
                                      width: 1,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                SvgPicture.asset(
                                                  IconManager.clock,
                                                  height: 16.h,
                                                  width: 16.w,
                                                ),
                                                SizedBox(width: 4.w),
                                                Text(
                                                  "Sun, Jun 26",
                                                  style: getMedium500Style14(
                                                    color:
                                                        ColorManager.black400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      100.r,
                                                    ),
                                                color: ColorManager.green100,
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8.w,
                                                  vertical: 2.w,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      height: 4.h,
                                                      width: 4.w,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: ColorManager
                                                            .black400,
                                                      ),
                                                    ),
                                                    SizedBox(width: 8.w),
                                                    Text(
                                                      "Paid",
                                                      style:
                                                          getMedium500Style12(
                                                            color: ColorManager
                                                                .green700,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(16.w),
                                      bottomRight: Radius.circular(16.w),
                                    ),
                                    color: ColorManager.gray,
                                    border: Border.all(
                                      color: Colors.black.withOpacity(0.04),
                                      width: 1,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: Container(
                                            height: 50.h,
                                            width: 50.w,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                                ),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            "Willie Kuphal",
                                            style: getSemiBold600Style14(
                                              color: ColorManager.black700,
                                            ),
                                          ),
                                          subtitle: Row(
                                            children: [
                                              SvgPicture.asset(
                                                IconManager.star,
                                                height: 16.h,
                                                width: 16.w,
                                              ),
                                              Text(
                                                "4.6",
                                                style: getSemiBold600Style12(
                                                  color: ColorManager.black700,
                                                ),
                                              ),
                                              Text(
                                                "(124 Reviews)",
                                                style: getRegular400Style12(
                                                  color: ColorManager.black300,
                                                ),
                                              ),
                                            ],
                                          ),
                                          trailing: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                "Photography",
                                                style: getMedium500Style12(
                                                  color: ColorManager.black300,
                                                ),
                                              ),
                                              SizedBox(height: 5.h),
                                              Text(
                                                "\$100.00",
                                                style: getSemiBold600Style14(
                                                  color: ColorManager.black700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 25.h),
                                        GestureDetector(
                                          onTap:(){
                                            Navigator.pushNamed(
                                              context,
                                              RouteName
                                                  .bookingRequestPendingScreen,
                                            );
                                          },
                                          child: Container(
                                            alignment: Alignment.center,
                                            width: double.maxFinite,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(
                                                99.r,
                                              ),
                                              color: ColorManager.purpleShade,
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(16.w),
                                              child: Text(
                                                "View Details",
                                                style: getMedium500Style12(
                                                  color: ColorManager.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
