import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constansts/color_manger.dart';
import '../../../../core/constansts/icon_manager.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/route/route_name.dart';
import '../../../widgets/custom_back_button.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';

class ChooseLocationScreen extends StatefulWidget {
  const ChooseLocationScreen({super.key});

  @override
  State<ChooseLocationScreen> createState() => _ChooseLocationScreenState();
}

class _ChooseLocationScreenState extends State<ChooseLocationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: SizedBox(
          height: 54.h,
          width: 54.w,
          child: CustomBackButton(context),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Choose your location",
                        style: getSemiBold600Style24(
                          color: ColorManager.black700,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        textAlign: TextAlign.center,
                        "Let’s find your unforgettable event. Choose a location below to get started.",
                        style: getRegular400Style16(
                          color: ColorManager.black300,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28.h),
                CustomFromField(
                  filled: true,
                  hintText: "Search location..",
                  prefixIcon: Icon(
                    Icons.search,
                    size: 24.sp,
                    color: ColorManager.black300,
                  ),
                ),
                SizedBox(height: 16.h),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouteName.chooseLocationMapScreen,
                    );
                  },
                  child: Container(
                    // height:56.h,
                    // width:double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(
                        width: 1.w,
                        color: ColorManager.black700,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(vertical: 15.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            IconManager.location,
                            height: 24,
                            width: 24,
                            colorFilter: ColorFilter.mode(
                              ColorManager.black700,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            "Set Location on Map",
                            style: getMedium500Style16(
                              color: ColorManager.black700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                Text(
                  "Current Location",
                  style: getSemiBold600Style16(color: ColorManager.black700),
                ),
                SizedBox(height: 9.h),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouteName.chooseLocationMapScreen,
                    );
                  },
                  child: Container(
                    height: 164.h,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      image: DecorationImage(
                        image: AssetImage(ImageManager.map),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 75.h),
                PrimaryButton(
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.signInScreen);
                  },
                  title: "Use Current Location",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
