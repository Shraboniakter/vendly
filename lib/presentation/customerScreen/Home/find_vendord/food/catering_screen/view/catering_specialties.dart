import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../../../core/constansts/color_manger.dart';
import '../../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../../core/resource/style_manager.dart';
import '../../../../../../../core/route/route_name.dart';
import '../../../../../../widgets/custom_back_button.dart';
import '../../../../../../widgets/primary_button.dart';


class CateringSpecialties extends StatefulWidget {
  const CateringSpecialties({super.key});

  @override
  State<CateringSpecialties> createState() => _CateringSpecialtiesState();
}

class _CateringSpecialtiesState extends State<CateringSpecialties> {
  //====================== pageView ====== controller =====================
  late final PageController _pageController;
  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle:true,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
        title: Text(
          textAlign:TextAlign.start,
          "Details",
        ),
      ),
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        child: Column(
          children: [
            SizedBox(
              height: 315.h,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                                "https://i.pravatar.cc/150?u=a042581f4e29026704d"),
                            fit: BoxFit.fill,
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 16.h,
                    child: SmoothPageIndicator(
                      controller: _pageController,
                      count: 4,
                      effect: ScrollingDotsEffect(
                        dotHeight: 8.h,
                        dotWidth: 8.w,
                        spacing: 6,
                        activeDotColor: ColorManager.purpleShade,
                        dotColor: ColorManager.gray,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding:EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          children: [
                            Text(
                              "Imperial Lunch",
                              style: getSemiBold600Style18(color: ColorManager.black700),
                            ),
                            Text(
                              "  (10+ items)",
                              style: getRegular400Style14(color: ColorManager.black700),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconManager.star,
                            height:16,
                            width:16,
                          ),
                          Text(
                            "4.6",
                            style: getSemiBold600Style12(color: ColorManager.black700),
                          ),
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
                  SizedBox(height:8.h),
                  Text(
                    "\$10/person",
                    style: getSemiBold600Style18(color: ColorManager.purpleShade),),
                  SizedBox(height:20.h),
                  Container(
                    width:double.maxFinite,
                    decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(16.r),
                        color:ColorManager.gray
                    ),
                    child:Padding(
                      padding:EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Description",
                            style: getSemiBold600Style16(color: ColorManager.black700),
                          ),
                          SizedBox(height:8.h),
                          Text(
                            textAlign:TextAlign.start,
                            "The Imperial Lunch is a carefully curated premium dining experience",
                            style: getRegular400Style14(color: ColorManager.black300),
                          ),
                          SizedBox(height:6.h),
                          Row(
                            children: [
                              SvgPicture.asset(IconManager.description,height:16.h,width:16.w,),
                              SizedBox(width:3.w),
                              Text(
                                "Creamy mushroom velouté",
                                style: getRegular400Style14(color: ColorManager.black400),
                              ),
                            ],
                          ),
                          SizedBox(height:6.h),
                          Row(
                            children: [
                              SvgPicture.asset(IconManager.description,height:16.h,width:16.w,),
                              SizedBox(width:3.w),
                              Text(
                                "Classic caesar royale",
                                style: getRegular400Style14(color: ColorManager.black400),
                              ),
                            ],
                          ),
                          SizedBox(height:6.h),
                          Row(
                            mainAxisAlignment:MainAxisAlignment.start,
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(IconManager.description,height:16.h,width:16.w,),
                              SizedBox(width:3.w),
                              Flexible(
                                child: Text(
                                  textAlign:TextAlign.start,
                                  "Herb-roasted chicken supreme",
                                  style: getRegular400Style14(color: ColorManager.black400),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height:6.h),
                          Row(
                            children: [
                              SvgPicture.asset(IconManager.description,height:16.h,width:16.w,),
                              SizedBox(width:3.w),
                              Text(
                                "Garlic & butter naan",
                                style: getRegular400Style14(color: ColorManager.black400),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height:20.h),
                  Container(
                    width:double.maxFinite,
                    decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(16.r),
                        color:ColorManager.gray
                    ),
                    child:Padding(
                      padding:EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Cancellation Policy:",
                                style: getMedium500Style14(color: ColorManager.black400),
                              ),
                              Row(
                                children: [
                                  Text(
                                    "Moderate",
                                    style: getSemiBold600Style16(color: ColorManager.black700),
                                  ),
                                  SizedBox(width:6.w),
                                  SvgPicture.asset(
                                    IconManager.information,
                                    height:16,
                                    width:16,
                                    colorFilter: ColorFilter.mode(
                                      ColorManager.purpleShade,
                                      BlendMode.srcIn,
                                    ),
                                  ),                                ],
                              ),
                            ],
                          ),
                          SizedBox(height:8.h),
                          Row(
                            mainAxisAlignment:MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Minimum Guests:",
                                style: getMedium500Style14(color: ColorManager.black400),
                              ),
                              Text(
                                "30 Person",
                                style: getSemiBold600Style14(color: ColorManager.black300),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height:20.h),
                  Align(
                    alignment:Alignment.centerRight,
                    child: Container(
                      decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(100.r),
                          border:Border.all(width:0.5.w,color:ColorManager.normal200),
                          color:ColorManager.white
                      ),
                      child:Padding(
                        padding:EdgeInsets.all(10.w),
                        child: Row(
                          mainAxisSize:MainAxisSize.min,
                          children: [
                            Container(
                              decoration:BoxDecoration(
                                  shape:BoxShape.circle,
                                  color:ColorManager.purpleShade
                              ),
                              child: Padding(
                                padding:EdgeInsets.all(8.w),
                                child: SvgPicture.asset(
                                  IconManager.question,
                                  height:20,
                                  width:20,
                                  colorFilter: ColorFilter.mode(
                                    ColorManager.white,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width:8.w),
                            Text(
                              "Do you have any\nquestion?",
                              style: getSemiBold600Style12(color: ColorManager.black400),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height:23.h),
                  PrimaryButton(
                      padding:EdgeInsets.symmetric(vertical:16.w),
                      title:"Book Service", onTap:(){
                    Navigator.pushNamed(context, RouteName.cateringBooking);
                  }),
                  SizedBox(height:20.h),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
