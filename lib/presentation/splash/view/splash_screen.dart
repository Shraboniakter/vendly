import 'dart:async';
import 'package:flutter/material.dart';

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
     backgroundColor:Colors.white,
    );
  }
}
