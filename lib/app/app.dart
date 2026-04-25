import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../core/theme/app_theme.dart';
import 'bindings/app_binding.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

class FaisalaApp extends StatelessWidget {
  const FaisalaApp({super.key});

  static Future<void> run() async {
    WidgetsFlutterBinding.ensureInitialized();
    await GetStorage.init();
    runApp(const FaisalaApp());
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ফয়সালা',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      initialBinding: AppBinding(),
      getPages: AppPages.pages,
    );
  }
}
