import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../core/resource/style_manager.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/custom_back_button.dart';
import '../../../../../widgets/custom_text_field.dart';
import '../../../../../widgets/primary_button.dart';
import '../../widgets/payment.dart';

class EventPlannerInformationScreen extends StatefulWidget {
  const EventPlannerInformationScreen({super.key});

  @override
  State<EventPlannerInformationScreen> createState() => _EventPlannerInformationScreenState();
}

class _EventPlannerInformationScreenState extends State<EventPlannerInformationScreen> {
  //===========================service =======================
  List<String> title = ["Services", "Vendor", "Type", "Dates", "Time"];
  List<String> subtitle = [
    "Wedding Bridal Makeup",
    "Velvet Glow Parlor",
    "Location",
    "Wed, 31 Dec 2025",
    "09:00 AM-12:00 PM",
  ];
  List<String> icon = [
    IconManager.box1,
    IconManager.vendor,
    IconManager.type,
    IconManager.date,
    IconManager.clock,
  ];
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
        title: Text(
          "Booking Information",
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(width: 1.w, color: ColorManager.black50),
                color: ColorManager.white,
              ),
              child: Padding(
                padding: EdgeInsets.all(8.w),
                child: Row(
                  children: [
                    Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          image: NetworkImage(
                            "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Wedding Ceremony",
                          style: getBold700Style16(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "Planner-Elina Jane",
                          style: getMedium500Style12(
                            color: ColorManager.black700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            SvgPicture.asset(
                              IconManager.star,
                              height: 20.h,
                              width: 20.w,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              "4.5",
                              style: getMedium500Style12(
                                color: ColorManager.black300,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Container(
                              height: 14.h,
                              width: 1.w,
                              color: ColorManager.black100,
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap:(){
                                Navigator.pushNamed(context, RouteName.allReviewsScreen);
                              },
                              child: Text(
                                "(124 Reviews)",
                                style: getRegular400Style12(color: ColorManager.black300),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: ColorManager.additional, width: 1.w),
                color: ColorManager.white,
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your Service",
                      style: getSemiBold600Style16(
                        color: ColorManager.black700,
                      ),
                    ),
                    ListView.builder(
                      itemCount: icon.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.all(7.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    icon[index],
                                    height: 20.h,
                                    width: 20.w,
                                    colorFilter: ColorFilter.mode(
                                      ColorManager.black400,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    title[index],
                                    style: getMedium500Style14(
                                      color: ColorManager.black400,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                subtitle[index],
                                style: getSemiBold600Style14(
                                  color: ColorManager.black700,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Text(
                      "Reference Images",
                      style: getMedium500Style16(color: ColorManager.black700),
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      height: 202.h,
                      width: double.maxFinite,
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 100.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.w),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Container(
                                  height: 80.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.w),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Container(
                                  height: 120.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.w),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 80.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.w),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Container(
                                  height: 110.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.w),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Container(
                                  height: 70.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.w),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Container(
                      height: 1.h,
                      width: double.maxFinite,
                      color: ColorManager.black50,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Price Details",
                      style: getSemiBold600Style16(
                        color: ColorManager.black700,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Per Guest Price",
                          style: getMedium500Style14(
                            color: ColorManager.black400,
                          ),
                        ),
                        Text(
                          "\$100.00",
                          style: getBold700Style14(
                            color: ColorManager.black700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 7.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Service Fee",
                          style: getMedium500Style14(
                            color: ColorManager.black400,
                          ),
                        ),
                        Text(
                          "\$200.00",
                          style: getBold700Style14(
                            color: ColorManager.black700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 7.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Guests",
                          style: getMedium500Style14(
                            color: ColorManager.black400,
                          ),
                        ),
                        Text(
                          "\$200.00",
                          style: getBold700Style14(
                            color: ColorManager.black700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 7.h),
                    Container(
                      height: 1.h,
                      width: double.maxFinite,
                      color: ColorManager.black50,
                    ),
                    SizedBox(height: 7.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total price",
                          style: getMedium500Style14(
                            color: ColorManager.black400,
                          ),
                        ),
                        Text(
                          "\$300.00",
                          style: getBold700Style14(
                            color: ColorManager.black700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              "Promo",
              style: getBold700Style14(color: ColorManager.black300),
            ),
            SizedBox(height: 8.h),
            CustomFromField(
              filled:true,
              prefixIcon: Padding(
                padding:EdgeInsets.all(16.w),
                child: SvgPicture.asset(
                  IconManager.discount,
                  height:20.h,
                  width:20.w,
                ),
              ),
              hintText:"Selected Promo",
            ),
            SizedBox(height: 24.h),
            PrimaryButton(
                padding:EdgeInsets.symmetric(vertical:16.w),
                title:"Add Card", onTap:(){
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) {
                  return DraggableScrollableSheet(
                    initialChildSize: 0.85,
                    minChildSize: 0.5,
                    maxChildSize: 0.95,
                    expand: false,
                    builder: (_, controller) {
                      return Payment(scrollController: controller);
                    },
                  );
                },
              );
            }),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
