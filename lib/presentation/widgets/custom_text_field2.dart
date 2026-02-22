import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constansts/color_manger.dart';
import '../../core/resource/style_manager.dart';


class CustomFromField2 extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool isSecured;
  final void Function(String)? onChanged;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final Color? fillColor;
  final TextStyle? style;
  final bool? filled;
  final VoidCallback? onTap;
  final bool readOnly;
  final BoxConstraints? suffixIconConstraints;


  const CustomFromField2({
    super.key,
    this.hintText,
    this.labelText,
    this.controller,
    this.keyboardType,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.isSecured = false,
    this.onChanged,
    this.contentPadding,
    this.enabledBorder,
    this.focusedBorder,
    this.fillColor,
    this.style,
    this.filled,
    this.onTap,
    this.readOnly = false,
    this.suffixIconConstraints,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType ?? TextInputType.text,
      obscureText: isSecured,
      validator: validator,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      style: style ?? getRegular400Style16(color: ColorManager.black700),
      decoration: InputDecoration(
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.w),
        filled: filled ?? false,
        fillColor: fillColor ?? ColorManager.normal25,
        hintText: hintText,
        labelText: labelText,
        hintStyle: getRegular400Style16(color: ColorManager.black200),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        suffixIconConstraints: suffixIconConstraints,
        enabledBorder:
            enabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(99.r),
              borderSide: BorderSide(color: ColorManager.purpleShade),
            ),
        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(99.r),
              borderSide: BorderSide(color: ColorManager.purpleShade, width: 1.5),
            ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99.r),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99.r),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
