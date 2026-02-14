import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/route/route_import_part.dart';
import 'core/route/route_name.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375,812),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        // theme: ThemeData(
        //   scaffoldBackgroundColor: Colors.white,
        //   canvasColor: Colors.white,
        //   pageTransitionsTheme: const PageTransitionsTheme(
        //     builders: {
        //       TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        //       TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        //     },
        //   ),
        // ),
        onGenerateRoute: AppRouter.getRoute,
        initialRoute: RouteName.splashRoute,
      ),
    );
  }
}
