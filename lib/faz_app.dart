import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/router/app_router.dart';
import 'core/utils/app_colors.dart';

class FazApp extends StatelessWidget {
  const FazApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return child!;
      },
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Faz App',
        theme: ThemeData(
          primaryColor: AppColors.primaryColor,
          scaffoldBackgroundColor: Colors.white,
          fontFamily: 'Tajawal',
        ),
        locale: const Locale('ar'),
        builder: (context, child) {
          return Directionality(textDirection: TextDirection.rtl, child: child!,);
        },
        routerConfig: AppRouter.router,
      )
    );
  }
}
