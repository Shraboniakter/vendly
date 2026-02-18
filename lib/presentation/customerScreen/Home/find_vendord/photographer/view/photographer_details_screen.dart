import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../../core/constansts/color_manger.dart';
import '../../../../../../core/resource/style_manager.dart';
import '../../../../../../core/widgets/custom_back_button.dart';

class PhotographerDetailsScreen extends StatefulWidget {
  const PhotographerDetailsScreen({super.key});

  @override
  State<PhotographerDetailsScreen> createState() => _PhotographerDetailsScreenState();
}

class _PhotographerDetailsScreenState extends State<PhotographerDetailsScreen> {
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
                        image:DecorationImage(image:AssetImage(ImageManager.img3),fit:BoxFit.fill)
                    ),
                    child:Padding(
                      padding:EdgeInsets.only(top:57.w,left:20.w,bottom:16.w),
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: 54.h,
                            width: 54.w,
                            child: CustomBackButton(context),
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
                    "Jose Villa (CA)",
                    style: getSemiBold600Style18(color: ColorManager.black700),
                  ),
                  SizedBox(height:8.h),
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image(image:AssetImage(ImageManager.camera),height:16.h,width:16.w,),
                          SizedBox(width:4.w),
                          Text(
                            "Photographers",
                            style: getRegular400Style14(color: ColorManager.black300),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Image(image:AssetImage(ImageManager.star),height:16.h,width:16.w,),
                          SizedBox(width:4.w),
                          Text(
                            "4.6",
                            style: getSemiBold600Style12(color: ColorManager.black700),
                          ),
                          Text(
                            "(124 Reviews)",
                            style: getRegular400Style12(color: ColorManager.black300),
                          ),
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
                    "Pink Petals Studio is a modern beauty and salon destination dedicated to enhancing natural elegance with care and creativity. Specializing in hair, nails, and makeup services..  Show More",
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
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Home Based",
                        style: getRegular400Style14(color: ColorManager.black300),
                      ),
                      IconButton(onPressed:(){}, icon:Icon(Icons.keyboard_arrow_down,size:22.sp,))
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
                         Image(image:AssetImage(ImageManager.information),height:16.h,width:16.w,),
                          SizedBox(width:12.w),
                          Text(
                            "If you want Home service then added Travel fee \n\$10/Km ",
                            style: getMedium500Style12(color: ColorManager.black400),
                          ),

                        ],
                      ),
                    ),
                  ),
                  SizedBox(height:20.h),
                  Container(height:1.h,width:double.maxFinite,color:ColorManager.black50,),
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
