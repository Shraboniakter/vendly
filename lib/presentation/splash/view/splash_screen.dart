import 'package:david_nlm_orderid/core/constansts/image_manager.dart';
import 'package:david_nlm_orderid/core/route/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constansts/color_manger.dart';
import '../../../core/resource/style_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Color?> _backgroundColorAnimation;
  late Animation<Color?> _textColorAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    
    _backgroundColorAnimation = ColorTween(
      begin: ColorManager.whiteColor,
      end: ColorManager.purpleShade,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _textColorAnimation = ColorTween(
      begin: ColorManager.purpleShade,
      end: ColorManager.whiteColor,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _animationController.forward();
    
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushNamed(context, RouteName.onboardingScreen);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: _backgroundColorAnimation.value,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  ImageManager.splashLogo, 
                  height: 141.h, 
                  width: 141.w,
                ),
                12.verticalSpace,
                Text(
                  "VENDLY",
                  style: getBold700Style18(
                    color: _textColorAnimation.value ?? ColorManager.whiteColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}