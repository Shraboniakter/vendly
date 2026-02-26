// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Padding CustomBackButton(BuildContext context, {VoidCallback? onPressed}) {
  final theme = Theme.of(context);
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      height: 48.h,
      width: 48.w,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: theme.brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
          size: 16,
        ),
        onPressed: onPressed ?? () => Navigator.pop(context),
      ),
    ),
  );
}
