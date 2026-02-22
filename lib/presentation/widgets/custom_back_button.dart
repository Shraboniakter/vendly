import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Padding CustomBackButton(
    BuildContext context, {
      VoidCallback? onPressed,
    }) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      height: 48.h,
      width: 48.w,
      decoration: const BoxDecoration(
        color: Color(0xFFEEF2F6),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(
          Icons.arrow_back,
          color: Colors.black,
          size: 16,
        ),
        onPressed: onPressed ?? () => Navigator.pop(context),
      ),
    ),
  );
}