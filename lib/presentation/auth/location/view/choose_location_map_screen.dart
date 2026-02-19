import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constansts/color_manger.dart';
import '../../../../core/constansts/icon_manager.dart';
import '../../../../core/resource/style_manager.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class ChooseLocationMapScreen extends StatefulWidget {
  const ChooseLocationMapScreen({super.key});

  @override
  State<ChooseLocationMapScreen> createState() =>
      _ChooseLocationMapScreenState();
}

class _ChooseLocationMapScreenState extends State<ChooseLocationMapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              height: 382.h,
              width: double.maxFinite,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(ImageManager.map),
                  fit: BoxFit.fill,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 57.w,
                  bottom: 24.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: 54.h,
                          width: 54.w,
                          child: CustomBackButton(context),
                        ),
                        Text(
                          "Choose Location",
                          style: getSemiBold600Style18(
                            color: ColorManager.black700,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image(
                            image: AssetImage(ImageManager.manu),
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      alignment: Alignment.center,
                      height: 48.h,
                      width: 48.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        color: ColorManager.white,
                      ),
                      child: Image(
                        image: AssetImage(ImageManager.currentLocation),
                        height: 24.h,
                        width: 24.w,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Transform.translate(
              offset: Offset(0, -10),
              child: Container(
                height: 450.h,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32.r),
                    topRight: Radius.circular(32.r),
                  ),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 47.w,
                    horizontal: 20.w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFromField(
                        filled: true,
                        hintText: "Search location..",
                        prefixIcon: Icon(
                          Icons.search,
                          size: 24.sp,
                          color: ColorManager.black300,
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 18.h,
                              width: 1.w,
                              color: ColorManager.black700,
                            ),
                            SizedBox(width: 8.w),
                        SvgPicture.asset(
                          IconManager.filter,
                          height:18,
                          width:18,
                          colorFilter: ColorFilter.mode(
                            ColorManager.black700,
                            BlendMode.srcIn,
                          ),
                        )
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        "Popular Location",
                        style: getSemiBold600Style18(
                          color: ColorManager.black700,
                        ),
                      ),
                      ListView.separated(
                        itemCount: 3,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => Padding(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          child: Divider(
                            thickness: 1,
                            color: ColorManager.black50,
                          ),
                        ),
                        itemBuilder: (context, index) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    IconManager.location,
                                    height:24,
                                    width:24,
                                    colorFilter: ColorFilter.mode(
                                      ColorManager.black700,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: 14.w),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Los Angeles",
                                        style: getMedium500Style14(
                                          color: ColorManager.black700,
                                        ),
                                      ),
                                      Text(
                                        "Popular Location",
                                        style: getRegular400Style12(
                                          color: ColorManager.black300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Text(
                                "3.21 KM",
                                style: getMedium500Style12(
                                  color: ColorManager.black700,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
