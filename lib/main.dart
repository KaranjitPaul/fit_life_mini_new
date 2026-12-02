import 'package:fit_life_mini_new/routes/app_pages.dart';
import 'package:fit_life_mini_new/routes/app_routes.dart';
import 'package:fit_life_mini_new/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const FitLifeApp());
}

class FitLifeApp extends StatelessWidget {
  const FitLifeApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitLife Mini',

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: .system,

      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
