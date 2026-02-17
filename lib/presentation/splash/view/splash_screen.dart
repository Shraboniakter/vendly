import 'dart:async';
import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constansts/color_manger.dart';
import '../../../core/resource/style_manager.dart';
import '../../../core/route/route_name.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // ======================== route manage ========================
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;
      Navigator.pushNamed(context, RouteName.onboardingScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageManager.splash),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 117.w, vertical: 318.w),
          child: Column(
            children: [
              Expanded(
                child: Image(
                  image: AssetImage(ImageManager.splashLogo),
                  height: 141.h,
                  width: 141.w,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                "VENDLY",
                style: getBold700Style18(color: ColorManager.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
