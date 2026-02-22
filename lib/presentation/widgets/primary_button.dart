import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constansts/color_manger.dart';
import '../../core/resource/style_manager.dart';
import '../../core/resource/utils.dart';


class PrimaryButton extends StatelessWidget {
  final String title;
  final double? borderRadius;
  final void Function()? onTap;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final Color? containerColor;
  final Border? border;
  const PrimaryButton({
    super.key,
    this.borderRadius,
    required this.title,
    required this.onTap,
    this.width,
    this.padding,
    this.textStyle,
    this.containerColor,
    this.border,
    this.isLoading = false,
  });

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        width: width ?? double.infinity,

        padding: padding ?? EdgeInsets.all(Utils.isTablet(context) ? 20 : 10.h),

        // padding ?? EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius ?? 24.r),
          //  color: containerColor ?? ColorManager.whiteColor,
          gradient: LinearGradient(
            colors: [
              ColorManager.purpleShade,
              ColorManager.purpleShade1,
              ColorManager.purpleShade2,
            ],
          ),
          border: border ?? Border.all(color: ColorManager.transparentColor),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  height: 24.h,
                  width: 24.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: ColorManager.whiteColor,
                  ),
                )
              : Text(
                  title,
                  style:
                      textStyle ??
                      getMedium500Style16(color: ColorManager.white),
                ),
        ),
      ),
    );
  }
}
