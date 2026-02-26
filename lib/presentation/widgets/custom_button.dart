// ignore_for_file: must_be_immutable

import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constansts/color_manger.dart';
import '../../core/resource/style_manager.dart';


class CustomButton extends StatelessWidget {
  String? text;
  Decoration? decoration;
  double? height;
  final Widget? icon;
  void Function()? onTap;
  AlignmentGeometry? alignment;
  TextStyle? style;
  double? width;
  CustomButton({
    super.key,
    this.text,
    this.decoration,
    this.height,
    this.icon,
    this.alignment,
    this.onTap,
    this.style,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: alignment ?? Alignment.center,
        height: height ?? 46.h,
        width: width ?? double.maxFinite,
        decoration:
            decoration ??
            BoxDecoration(
              borderRadius: BorderRadius.circular(24.r),
              image: DecorationImage(
                image: AssetImage(ImageManager.splash),
                fit: BoxFit.fill,
              ),
            ),
        child: Text(
          text ?? "",
          style: getMedium500Style16(color: ColorManager.white),
        ),
      ),
    );
  }
}
