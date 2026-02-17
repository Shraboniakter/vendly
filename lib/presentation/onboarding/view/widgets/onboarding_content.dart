import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/resource/style_manager.dart';
import '../../model/onboard_model.dart';

class OnboardingContent extends StatelessWidget {
  const OnboardingContent({super.key, required this.item});

  final OnboadContentModel item;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40.r)),
          child: Image.asset(
            item.img,
            height: 510.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 40.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                textAlign: TextAlign.center,
                item.title,
                style: getSemiBold600Style28(color: ColorManager.black700),
              ),

              SizedBox(height: 10.h),
              Text(
                textAlign: TextAlign.center,
                item.subTitle,
                style: getRegular400Style16(color: ColorManager.black300),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
