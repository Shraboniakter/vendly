import 'dart:developer';

import 'package:david_nlm_orderid/presentation/onboarding/viewmodel/onboarding_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constansts/color_manger.dart';
import '../../../core/resource/style_manager.dart';
import '../../../core/route/route_name.dart';
import '../../widgets/primary_button.dart';
import '../widgets/onboarding_content.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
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
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              ref.read(onboadingProvider.notifier).indexChange(index);
            },
            itemCount: ref
                .read(onboadingProvider.notifier)
                .onboadDataList
                .length,
            itemBuilder: (context, index) {
              final item = ref
                  .read(onboadingProvider.notifier)
                  .onboadDataList[index];
              return OnboardingContent(item: item);
            },
          ),
          Positioned(
            top: 52.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  ...List.generate(
                    ref.read(onboadingProvider.notifier).onboadDataList.length,
                    (dotIndex) {
                      final currentIndex = ref.watch(onboadingProvider).index;
                      final isSelected = dotIndex == currentIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 6.h,
                        width: isSelected ? 67.w : 67.w,
                        margin: EdgeInsets.symmetric(horizontal: 2.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.r),
                          color: isSelected
                              ? ColorManager.purpleShade1
                              : ColorManager.white,
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 10.w),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.userSelection);
                      // _pageController.animateToPage(
                      //   ref
                      //           .read(onboadingProvider.notifier)
                      //           .onboadDataList
                      //           .length -
                      //       1,
                      //   duration: const Duration(milliseconds: 300),
                      //   curve: Curves.easeInOut,
                      // );
                    },
                    child: Text(
                      'Skip',
                      style: getMedium500Style14(color: ref.watch(onboadingProvider).index ==
                      ref
                              .read(onboadingProvider.notifier)
                              .onboadDataList
                              .length -
                          1
                  ? ColorManager.blackColor: ColorManager.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 40.h,
            left: 20.w,
            right: 20.w,
            child: PrimaryButton(
              title:
                  ref.watch(onboadingProvider).index ==
                      ref
                              .read(onboadingProvider.notifier)
                              .onboadDataList
                              .length -
                          1
                  ? 'Get Started'
                  : 'Next',
              onTap: () {
                final index = ref.read(onboadingProvider).index!;
                if (index ==
                    ref.read(onboadingProvider.notifier).onboadDataList.length -
                        1) {
                  Navigator.pushNamed(context, RouteName.userSelection);
                  log('Get Started Tapped');
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
