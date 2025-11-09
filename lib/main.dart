import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_absence/initial_binding.dart';
import 'core/config/mongodb_config.dart';
import 'core/theme/app_theme.dart';
import 'core/controllers/session_controller.dart';
import 'routes/app_pages.dart';
import 'package:logging/logging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Smart Absence',
      theme: AppTheme.light,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
    );
  }
}
