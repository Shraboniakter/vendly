import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../core/constansts/color_manger.dart';
import '../../../../../core/constansts/icon_manager.dart';
import '../../../../../core/resource/style_manager.dart';
import '../../../../../core/route/route_name.dart';
import '../../../../widgets/custom_text_field2.dart';
import '../viewmodel/home_screen_viewmodel.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<String> icon = [
    IconManager.beauty,
    IconManager.creative,
    IconManager.event,
    IconManager.rentais,
    IconManager.food,
    IconManager.venues,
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
    final theme = Theme.of(context);
    final selectedIndex = ref.watch(homeSelection);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 3.w),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  height: 56.h,
                  width: 56.w,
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
                  "Hello Nazanin!",
                  style: theme.textTheme.headlineLarge,
                ),
                subtitle: Row(
                  children: [
                    SvgPicture.asset(
                      IconManager.location,
                      height: 20,
                      width: 20,
                      colorFilter: ColorFilter.mode(
                        ColorManager.black300,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text("New York, NY", style: theme.textTheme.titleSmall),
                  ],
                ),
                trailing: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      RouteName.notificationScreen,
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorManager.gray,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: SvgPicture.asset(
                        IconManager.notification,
                        height: 20,
                        width: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFromField2(
                      hintText: 'Search service & locations',
                      readOnly: true,
                      onTap: () {
                        Navigator.pushNamed(context, RouteName.findVendors);
                      },
                      prefixIcon: Icon(
                        Icons.search,
                        size: 20.sp,
                        color: ColorManager.black300,
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 12.w),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: SvgPicture.asset(
                                IconManager.preference,
                                height: 20,
                                width: 20,
                                colorFilter: ColorFilter.mode(
                                  ColorManager.black300,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            GestureDetector(
                              onTap: () {},
                              child: SvgPicture.asset(
                                IconManager.album,
                                height: 20,
                                width: 20,
                                colorFilter: ColorFilter.mode(
                                  ColorManager.black300,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      suffixIconConstraints: BoxConstraints(minWidth: 65.w),
                    ),
                    SizedBox(height: 20.h),
                    SizedBox(
                      height: 165.h,
                      child: PageView.builder(
                        controller: _pageController,
                        scrollDirection: Axis.horizontal,
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.w),
                            child: Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "https://i.pravatar.cc/150?u=a042581f4e29026704d",
                                  ),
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
                                  ],
                                ),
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
                      "Our Services",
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
                        itemCount: icon.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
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
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      icon[index],
                                      height: 36.h,
                                      width: 36.w,
                                      colorFilter: ColorFilter.mode(
                                        selection
                                            ? ColorManager.white
                                            : ColorManager.black400,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    SizedBox(height: 6.h),
                                    Flexible(
                                      child: Text(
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
                            SvgPicture.asset(
                              IconManager.other,
                              height: 28.h,
                              width: 28.w,
                              colorFilter: ColorFilter.mode(
                                ColorManager.black400,
                                BlendMode.srcIn,
                              ),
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
                    SizedBox(
                      height: 220.h,
                      child: GridView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 2,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 0.8,
                        ),
                        itemBuilder: (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                width: 1.w,
                                color: ColorManager.black6,
                              ),
                              color: ColorManager.white,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(12.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 121.h,
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12.r),
                                      image: DecorationImage(
                                        image: AssetImage(ImageManager.wavy),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(8.w),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              color: ColorManager.gray,
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(6.w),
                                              child: Text(
                                                "40% Off",
                                                style: getMedium500Style10(
                                                  color: ColorManager.black500,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: ColorManager.gray,
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(5.w),
                                              child: SvgPicture.asset(
                                                IconManager.favourite,
                                                height: 14,
                                                width: 14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          //maxLines: 1,
                                          // overflow: TextOverflow.ellipsis,
                                          "Hair Protein Treatment",
                                          style: getSemiBold600Style14(
                                            color: ColorManager.black500,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16.w),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SvgPicture.asset(
                                            IconManager.star,
                                            height: 14,
                                            width: 14,
                                          ),
                                          SizedBox(width: 4.w),
                                          Text(
                                            "4.5",
                                            style: getMedium500Style12(
                                              color: ColorManager.black300,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4.h),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        IconManager.mosqueLocation,
                                        height: 16,
                                        width: 16,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        "Pink Petals Studio",
                                        style: getRegular400Style12(
                                          color: ColorManager.black300,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4.h),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        IconManager.location,
                                        height: 14,
                                        width: 14,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        "New York, NY(1.2 Km)",
                                        style: getRegular400Style12(
                                          color: ColorManager.black300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
