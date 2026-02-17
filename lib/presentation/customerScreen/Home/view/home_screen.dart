import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../viewmodel/home_screen_viewmodel.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<String> img = [
    ImageManager.categories,
    ImageManager.categories1,
    ImageManager.categories2,
    ImageManager.categories3,
    ImageManager.categories4,
    ImageManager.categories5,
  ];
  List<String> title = [
    "Beauty & Personal Care",
    "Creative &Media Services",
    'Event Services',
    "Rentals",
    "Food & Bev",
    "Venues",
  ];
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
    final selectedIndex = ref.watch(homeSelection);

    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: Image(
                    image: AssetImage(ImageManager.img),
                    height: 56.h,
                    width: 56.w,
                  ),
                  title: Text(
                    "Hello Nazanin!",
                    style: getSemiBold600Style20(color: ColorManager.black700),
                  ),
                  subtitle: Row(
                    children: [
                      Image(
                        image: AssetImage(ImageManager.location),
                        height: 20.h,
                        width: 20.w,
                        color: ColorManager.black300,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "New York, NY",
                        style: getRegular400Style14(
                          color: ColorManager.black300,
                        ),
                      ),
                    ],
                  ),
                  trailing: Image(
                    image: AssetImage(ImageManager.notification),
                    height: 44.h,
                    width: 44.w,
                  ),
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFromField(
                        hintText: 'Search service & locations',
                        prefixIcon: Icon(
                          Icons.search,
                          size: 20.sp,
                          color: ColorManager.black300,
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image(
                              image: AssetImage(ImageManager.preference),
                              height: 20.h,
                              width: 20.w,
                            ),
                            SizedBox(width: 8.w),
                            Image(
                              image: AssetImage(ImageManager.album),
                              height: 20.h,
                              width: 20.w,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                      SizedBox(
                        height: 165.h,
                        child: PageView.builder(
                          controller: _pageController,
                          scrollDirection: Axis.horizontal,
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            return Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: ColorManager.purpleShade,
                                image: DecorationImage(
                                  image: AssetImage(ImageManager.wavy),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Get Glam Tonight",
                                          style: getSemiBold600Style14(
                                            color: ColorManager.white,
                                          ),
                                        ),
                                        Text(
                                          "\$20 OFF",
                                          style: getBold700Style24(
                                            color: ColorManager.white,
                                          ),
                                        ),
                                        Text(
                                          "on your first booking",
                                          style: getMedium500Style16(
                                            color: ColorManager.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(top: 11.w),
                                      child: Image(
                                        image: AssetImage(ImageManager.img1),
                                        height: 154.h,
                                        width: 117.w,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Align(
                        alignment: Alignment.center,
                        child: SmoothPageIndicator(
                          controller: _pageController,
                          count: 4,
                          axisDirection: Axis.horizontal,
                          effect: WormEffect(
                            dotHeight: 12.h,
                            dotWidth: 12.w,
                            spacing: 8,
                            activeDotColor: ColorManager.purpleShade,
                            dotColor: ColorManager.gray,
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        "Categories",
                        style: getSemiBold600Style16(
                          color: ColorManager.black700,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        height: 230.h,
                        child: GridView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: img.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 12.w,
                                mainAxisSpacing: 12.h,
                                childAspectRatio: 1,
                              ),
                          itemBuilder: (context, index) {
                            final selection = selectedIndex == index;

                            return GestureDetector(
                              onTap: () {
                                ref.read(homeSelection.notifier).state = index;
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: selection
                                      ? ColorManager.purpleShade
                                      : ColorManager.gray,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    width: 1.w,
                                    color: selection
                                        ? ColorManager.black2
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(12.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(img[index]),
                                        height: 35.h,
                                        width: 35.w,
                                        color: selection
                                            ? ColorManager.white
                                            : ColorManager.black400,
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        title[index],
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: getMedium500Style12(
                                          color: selection
                                              ? ColorManager.white
                                              : ColorManager.black400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          color: ColorManager.gray,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 16.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image(
                                image: AssetImage(ImageManager.others),
                                height: 28.h,
                                width: 28.w,
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                "Others",
                                style: getMedium500Style18(
                                  color: ColorManager.black400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        "Popular Services",
                        style: getSemiBold600Style16(
                          color: ColorManager.black700,
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // SizedBox(
                      //   height: 230.h,
                      //   child: GridView.builder(
                      //     physics: NeverScrollableScrollPhysics(),
                      //     shrinkWrap: true,
                      //     itemCount:2,
                      //     gridDelegate:
                      //         SliverGridDelegateWithFixedCrossAxisCount(
                      //           crossAxisCount:2,
                      //           crossAxisSpacing: 12.w,
                      //           mainAxisSpacing: 12.h,
                      //           childAspectRatio: 1,
                      //         ),
                      //     itemBuilder: (context, index) {
                      //       return Container(
                      //         decoration: BoxDecoration(
                      //           borderRadius: BorderRadius.circular(12.r),
                      //           color: ColorManager.lightGray,
                      //         ),
                      //         child: Padding(
                      //           padding: EdgeInsets.all(12.w),
                      //           child: Column(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Container(
                      //                 height: 121.h,
                      //                 width: double.maxFinite,
                      //                 decoration: BoxDecoration(
                      //                   borderRadius: BorderRadius.circular(
                      //                     12.r,
                      //                   ),
                      //                   image: DecorationImage(
                      //                     image: AssetImage(ImageManager.img),
                      //                     fit: BoxFit.fill,
                      //                   ),
                      //                 ),
                      //                 child: Padding(
                      //                   padding: EdgeInsets.all(8.w),
                      //                   child: Row(
                      //                     mainAxisAlignment:
                      //                         MainAxisAlignment.spaceBetween,
                      //                     children: [
                      //                       Container(
                      //                         decoration: BoxDecoration(
                      //                           borderRadius:
                      //                               BorderRadius.circular(12.r),
                      //                           color: ColorManager.gray,
                      //                         ),
                      //                         child: Padding(
                      //                           padding: EdgeInsets.all(6.w),
                      //                           child: Text(
                      //                             "40% Off",
                      //                             style: getMedium500Style10(
                      //                               color:
                      //                                   ColorManager.black500,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ),
                      //                       Container(
                      //                         decoration: BoxDecoration(
                      //                           shape: BoxShape.circle,
                      //                           color: ColorManager.gray,
                      //                         ),
                      //                         child: Padding(
                      //                           padding: EdgeInsets.all(5.w),
                      //                           child: Image(
                      //                             image: AssetImage(
                      //                               ImageManager.favourite,
                      //                             ),
                      //                             height: 14.h,
                      //                             width: 14.w,
                      //                           ),
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ),
                      //               SizedBox(height: 4.h),
                      //               Row(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 children: [
                      //                   Text(
                      //                     "Hair Protein Treatment",
                      //                     style: getSemiBold600Style14(
                      //                       color: ColorManager.black500,
                      //                     ),
                      //                     overflow: TextOverflow.ellipsis,
                      //                   ),
                      //                   SizedBox(width: 16.w),
                      //                   Row(
                      //                     children: [
                      //                       Image(
                      //                         image: AssetImage(
                      //                           ImageManager.star,
                      //                         ),
                      //                         height: 14.h,
                      //                         width: 14.w,
                      //                       ),
                      //                       SizedBox(width: 4.w),
                      //                       Text(
                      //                         "4.5",
                      //                         style: getMedium500Style12(
                      //                           color: ColorManager.black300,
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 ],
                      //               ),
                      //               SizedBox(height: 4.h),
                      //               Row(
                      //                 children: [
                      //                   Image(
                      //                     image: AssetImage(
                      //                       ImageManager.mosqueLocation,
                      //                     ),
                      //                     height: 16.h,
                      //                     width: 16.w,
                      //                   ),
                      //                   SizedBox(width: 4.w),
                      //                   Text(
                      //                     "Pink Petals Studio",
                      //                     style: getRegular400Style12(
                      //                       color: ColorManager.black300,
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //               SizedBox(height: 4.h),
                      //               Row(
                      //                 children: [
                      //                   Image(
                      //                     image: AssetImage(
                      //                       ImageManager.location,
                      //                     ),
                      //                     height: 16.h,
                      //                     width: 16.w,
                      //                     color: ColorManager.black300,
                      //                   ),
                      //                   SizedBox(width: 4.w),
                      //                   Text(
                      //                     "New York, NY(1.2 Km)",
                      //                     style: getRegular400Style12(
                      //                       color: ColorManager.black300,
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       );
                      //     },
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
