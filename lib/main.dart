import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'features/menu/presentation/pages/menu_page.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/detail/presentation/pages/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Feature Real Estate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/home',
      home: HomePage(),

      getPages: [
        GetPage(name: '/menu', page: () => const MenuScreenPage()),
        GetPage(name: '/home', page: () => HomePage()),
        GetPage(name: '/detail', page: () => const DetailPage()),
      ],
    );
  }
}
