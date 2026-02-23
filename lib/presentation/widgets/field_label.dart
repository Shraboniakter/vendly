import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FieldLabel extends StatelessWidget {
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;

  const FieldLabel({
    super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h), // ScreenUtil for responsive padding
      child: Text(
        text,
        style: TextStyle(
          fontWeight: fontWeight ?? FontWeight.w500,
          fontSize: fontSize ?? 15.sp, // ScreenUtil for responsive font
          color: color ?? Colors.black87,
        ),
      ),
    );
  }
}