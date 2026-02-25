import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/route/route_import_part.dart';
import 'core/route/route_name.dart';
import 'core/themes/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        // theme: AppTheme.light,
        // darkTheme: AppTheme.dark,
        // themeMode: ThemeMode.system,
        onGenerateRoute: AppRouter.getRoute,
        initialRoute: RouteName.tradeLicense
        ,
      ),
    );
  }
}
