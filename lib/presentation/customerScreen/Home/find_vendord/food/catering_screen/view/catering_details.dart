import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../../../core/constansts/color_manger.dart';
import '../../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../../core/constansts/image_manager.dart';
import '../../../../../../../core/resource/style_manager.dart';
import '../../../../../../../core/route/route_name.dart';
import '../../../../../../widgets/custom_back_button.dart';
import '../../../../../../widgets/custom_dropdown_button.dart';

class CateringDetails extends StatefulWidget {
  const CateringDetails({super.key});

  @override
  State<CateringDetails> createState() => _CateringDetailsState();
}

class _CateringDetailsState extends State<CateringDetails> {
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
    return  Scaffold(
      backgroundColor:ColorManager.white,
      body:SingleChildScrollView(
        scrollDirection:Axis.vertical,
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            SizedBox(
              height:315.h,
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return    Container(
                    height:315.h,
                    width:double.maxFinite,
                    decoration:BoxDecoration(
                        image:DecorationImage(image:AssetImage(ImageManager.image),fit:BoxFit.fill)
                    ),
                    child:Padding(
                      padding:EdgeInsets.only(top:57.w,left:20.w,bottom:16.w),
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 54.h,
                                width: 54.w,
                                child: CustomBackButton(context),
                              ),
                              SizedBox(width:89.w),
                              Text(
                                textAlign:TextAlign.start,
                                "Details",
                                style: getSemiBold600Style18(color: ColorManager.white),
                              ),

                            ],
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: SmoothPageIndicator(
                              controller: _pageController,
                              count: 4,
                              axisDirection: Axis.horizontal,
                              effect: ScrollingDotsEffect(
                                dotHeight:8.h,
                                dotWidth:8.w,
                                spacing:6,
                                activeDotColor: ColorManager.purpleShade,
                                dotColor: ColorManager.gray,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding:EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  Text(
                    "The Hungry Catering",
                    style: getSemiBold600Style18(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconManager.catering,
                            height:16,
                            width:16,
                            colorFilter: ColorFilter.mode(
                              ColorManager.black300,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width:4.w),
                          Text(
                            "Catering",
                            style: getRegular400Style14(color: ColorManager.black300),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconManager.star,
                            height:16,
                            width:16,
                          ),
                          SizedBox(width:4.w),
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
                  ) ,
                  SizedBox(height:20.h),
                  Text(
                    "Description",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Text(
                    textAlign:TextAlign.start,
                    "The Hungry Catering is where bold flavors and good company come together. We serve freshly prepared comfort food inspired by local favorites and global tastes, made with quality...  Show More",
                    style: getRegular400Style14(color: ColorManager.black300),
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                  SizedBox(height:20.h),
                  Text(
                    "Operated Services ",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Row(
                    children: [
                      Text(
                        "Home",
                        style: getRegular400Style14(color: ColorManager.black300),
                      ),
                      Icon(Icons.keyboard_arrow_down,size:20.sp,color:ColorManager.black300)
                    ],
                  ),
                  SizedBox(height:8.h),
                  Container(
                    decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(12.r),
                        color:ColorManager.gray
                    ),
                    child:Padding(
                      padding:EdgeInsets.all(12.w),
                      child: Row(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            IconManager.information,
                            height:16,
                            width:16,
                            colorFilter: ColorFilter.mode(
                              ColorManager.purpleShade,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width:12.w),
                          Text(
                            maxLines:2,
                            "If you want Home service then added \nTravel fee \$10/Km",
                            style: getMedium500Style12(color: ColorManager.black400),
                          ),

                        ],
                      ),
                    ),
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                  SizedBox(height:20.h),
                  //=========================== packages =====================
                  Text(
                    "Packages & Catering",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  CustomMultiSelectDropdown(items:["Premium Lunch ","Buffet" ],hint:"Premium Lunch",),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                  SizedBox(height:20.h),
                  Text(
                    "Specialties",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.cateringSpecialties);
                    },
                    child: Container(
                      decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(16.r),
                          border:Border.all(width:0.5.w,color:ColorManager.purpleShade),
                          color:ColorManager.gray
                      ),
                      child:Padding(
                        padding:EdgeInsets.all(12.w),
                        child: Row(
                          mainAxisAlignment:MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height:70.h,
                                  width:70.w,
                                  decoration:BoxDecoration(
                                      borderRadius:BorderRadius.circular(10.r),
                                      image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                                  ),
                                ),
                                SizedBox(width:10.w),
                                Column(
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Imperial Lunch",
                                      style: getSemiBold600Style14(color: ColorManager.black700),
                                    ),
                                    SizedBox(height:26.h),
                                    Text(
                                      "10+ Items",
                                      style: getSemiBold600Style12(color: ColorManager.blackSeco),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment:CrossAxisAlignment.end,
                              mainAxisSize:MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    "\$10/person",
                                    style: getSemiBold600Style16(color: ColorManager.purpleShade),
                                  ),
                                ),
                                SizedBox(height:26.h),
                                Icon(Icons.arrow_forward_ios_rounded,size:16.sp,)
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height:12.h),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.cateringSpecialties);
                    },
                    child: Container(
                      decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(16.r),
                          border:Border.all(width:0.5.w,color:ColorManager.purpleShade),
                          color:ColorManager.gray
                      ),
                      child:Padding(
                        padding:EdgeInsets.all(12.w),
                        child: Row(
                          mainAxisAlignment:MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height:70.h,
                                  width:70.w,
                                  decoration:BoxDecoration(
                                      borderRadius:BorderRadius.circular(10.r),
                                      image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                                  ),
                                ),
                                SizedBox(width:10.w),
                                Column(
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Prestige Platter",
                                      style: getSemiBold600Style14(color: ColorManager.black700),
                                    ),
                                    SizedBox(height:26.h),
                                    Text(
                                      "10+ Items",
                                      style: getSemiBold600Style12(color: ColorManager.blackSeco),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize:MainAxisSize.min,
                              crossAxisAlignment:CrossAxisAlignment.end,
                              children: [
                                Flexible(
                                  child: Text(
                                    "\$10/person",
                                    style: getSemiBold600Style16(color: ColorManager.purpleShade),
                                  ),
                                ),
                                SizedBox(height:26.h),
                                Icon(Icons.arrow_forward_ios_rounded,size:16.sp,)
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height:20.h),
                  Text(
                    "Duration",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Text(
                    "01:00 PM-02:00 PM",
                    style: getRegular400Style14(color: ColorManager.black300),
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                  SizedBox(height:20.h),
                  Text(
                    "Location",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Text(
                    "New York, NY",
                    style: getRegular400Style14(color: ColorManager.black300),
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                  SizedBox(height:20.h),
                  Text(
                    "Work Gallery",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height:170.h,
                            width:238.w,
                            decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.r),
                                image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                            ),
                          ),
                          Column(
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              Container(
                                height:80.h,
                                width:87.w,
                                decoration:BoxDecoration(
                                    borderRadius:BorderRadius.circular(10.r),
                                    image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                                ),
                              ),
                              SizedBox(height:10.h),
                              Container(
                                height:80.h,
                                width:87.w,
                                decoration:BoxDecoration(
                                    borderRadius:BorderRadius.circular(10.r),
                                    image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height:10.h),
                      Row(
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height:130.h,
                            width:162.w,
                            decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.r),
                                image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                            ),
                          ),
                          Container(
                            height:130.h,
                            width:163.w,
                            decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.r),
                                image:DecorationImage(image:NetworkImage("https://i.pravatar.cc/150?u=a042581f4e29026704d"),fit:BoxFit.fill)
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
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
                  SizedBox(height:20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
