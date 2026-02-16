import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/constansts/color_manger.dart';
import '../../../core/resource/style_manager.dart';
import '../../../core/route/route_name.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  //  ============================ controller =================================
  late PageController controller;
  @override
  void initState() {
    super.initState();
    controller = PageController();
  }

  List<String> img = [
    ImageManager.onboarding,
    ImageManager.onboarding1,
    ImageManager.onboarding2,
    ImageManager.onboarding3,
  ];
  List<String> title = [
    "Everything You Need, In One Place",
    "Discover. Book. Create.",
    "Built on Trust and Ease",
    "Bring Your Vision to Life",
  ];
  List<String> subtitle = [
    "Beauty, creativity, and event services brought together to make planning effortless.",
    "Find trusted professionals, explore real work, and book with confidence.",
    "Clear pricing, secure deposits, and simple communication — so everyone’s time is respected.",
    "From everyday services to unforgettable events — everything you need to make it happen.",
  ];
  List<String> buttonText = ["Next", "Next", "Next", "Get Started"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        itemCount: img.length,
        controller: controller,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            height: double.maxFinite,
            width: double.maxFinite,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(img[index]),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Padding(
                    padding: EdgeInsets.only(top: 60.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SmoothPageIndicator(
                          controller: controller,
                          count: img.length,
                          axisDirection: Axis.horizontal,
                          effect: SlideEffect(
                            spacing: 6,
                            radius: 100,
                            dotWidth: 67.w,
                            dotHeight: 6.h,
                            dotColor: ColorManager.white,
                            activeDotColor: ColorManager.purpleShade,
                          ),
                        ),

                        // ============================= skip Button ==========================
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RouteName.userSelection,
                            );
                          },
                          child: Text(
                            "Skip",
                            style: getRegular400Style14(
                              color: ColorManager.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 302.h,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(40.r),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 40.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          title[index],
                          textAlign: TextAlign.center,
                          style: getSemiBold600Style28(color: ColorManager.b),
                        ),
                        6.verticalSpace,
                        Text(
                          subtitle[index],
                          textAlign: TextAlign.center,
                          style: getBold700Style18(
                            color: ColorManager.black300,
                          ),
                        ),
                        26.verticalSpace,
                        // ============================ button ===========================
                        CustomButton(
                          onTap: () {
                            if (index < img.length - 1) {
                              controller.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeIn,
                              );
                            } else {
                              Navigator.pushNamed(
                                context,
                                RouteName.userSelection,
                              );
                            }
                          },
                          text: buttonText[index],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
