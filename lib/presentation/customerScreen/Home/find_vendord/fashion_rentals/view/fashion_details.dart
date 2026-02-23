import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/constansts/icon_manager.dart';
import '../../../../../../core/constansts/image_manager.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/custom_back_button.dart';


class FashionDetails extends StatefulWidget {
  const FashionDetails({super.key});

  @override
  State<FashionDetails> createState() => _FashionDetailsState();
}

class _FashionDetailsState extends State<FashionDetails> {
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
                    "Luxe Dress Lounge",
                    style: getSemiBold600Style18(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconManager.fashion,
                            height:16,
                            width:16,
                            colorFilter: ColorFilter.mode(
                              ColorManager.black300,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width:4.w),
                          Text(
                            " Woman Dresses",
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
                    "Rent premium outfits for weddings, parties, proms, and photoshoots. Cleaned and inspected before every booking, with clear sizing and pickup options.",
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
                        "Location Based",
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
                            "2 Days minimum rental",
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
                    "Specialties",
                    style: getSemiBold600Style16(color: ColorManager.black700),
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
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Bridal  Dress",
                            style: getMedium500Style16(color: ColorManager.black400),
                          ),
                          Icon(Icons.keyboard_arrow_down_outlined,size:20.sp,color:ColorManager.black300,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
                  SizedBox(height:20.h),
                  Text(
                    "Packages",
                    style: getSemiBold600Style16(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.fashionPackages);
                    },
                    child: Container(
                      decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(16.r),
                          border:Border.all(width:0.5.w,color:ColorManager.purpleShade),
                          color:ColorManager.gray
                      ),
                      child:Padding(
                        padding:EdgeInsets.all(10.w),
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
                                  mainAxisSize:MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisSize:MainAxisSize.min,
                                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Bridal Gown",
                                            style: getSemiBold600Style14(color: ColorManager.black700),
                                          ),
                                        ),
                                        SizedBox(width:15.w),
                                        Text(
                                          "\$30/Day",
                                          style: getMedium500Style16(color: ColorManager.purpleShade),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height:26.h),
                                    Row(
                                      mainAxisSize:MainAxisSize.min,
                                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Exotic Cars  | Event Pickup",
                                            style: getSemiBold600Style12(color: ColorManager.blackSeco),
                                          ),
                                        ),
                                        SizedBox(width:20.w),
                                        Icon(Icons.arrow_forward_ios_rounded,size:16.sp,)
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height:12.h),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.fashionPackages);
                    },
                    child: Container(
                      decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(16.r),
                          border:Border.all(width:0.5.w,color:ColorManager.purpleShade),
                          color:ColorManager.gray
                      ),
                      child:Padding(
                        padding:EdgeInsets.all(10.w),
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
                                  mainAxisSize:MainAxisSize.min,
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize:MainAxisSize.min,
                                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Bridal Gown",
                                            style: getSemiBold600Style14(color: ColorManager.black700),
                                          ),
                                        ),
                                       SizedBox(width:15.w),
                                        Text(
                                          "\$30/Day",
                                          style: getMedium500Style16(color: ColorManager.purpleShade),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height:20.h),
                                    Row(
                                      mainAxisSize:MainAxisSize.min,
                                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Exotic Cars  | Event Pickup",
                                            style: getSemiBold600Style12(color: ColorManager.blackSeco),
                                          ),
                                        ),
                                        SizedBox(width:20.w),
                                        Icon(Icons.arrow_forward_ios_rounded,size:16.sp,)
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height:12.h),
                  GestureDetector(
                    onTap:(){
                      Navigator.pushNamed(context, RouteName.fashionPackages);
                    },
                    child: Container(
                      decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(16.r),
                          border:Border.all(width:0.5.w,color:ColorManager.purpleShade),
                          color:ColorManager.gray
                      ),
                      child:Padding(
                        padding:EdgeInsets.all(10.w),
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
                                  mainAxisSize:MainAxisSize.min,
                                  crossAxisAlignment:CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize:MainAxisSize.min,
                                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Bridal  Dress",
                                            style: getSemiBold600Style14(color: ColorManager.black700),
                                          ),
                                        ),
                                        SizedBox(width:15.w),
                                        Text(
                                          "\$30/Day",
                                          style: getMedium500Style16(color: ColorManager.purpleShade),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height:26.h),
                                    Row(
                                      mainAxisSize:MainAxisSize.min,
                                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Exotic Cars  | Event Pickup",
                                            style: getSemiBold600Style12(color: ColorManager.blackSeco),
                                          ),
                                        ),
                                        SizedBox(width:20.w),
                                        Icon(Icons.arrow_forward_ios_rounded,size:16.sp,)
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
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
