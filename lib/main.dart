import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';
import 'package:vendorui/Routes/page_routes.dart';
 // Tumche routes logic

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // App title
      title: 'AgrowFresh',

      // Debug banner kadhun taknya sathi
      debugShowCheckedModeBanner: false,

      // Initial Route: AgrowFresh sathi Splash Screen asava
      initialRoute: AppPages.INITIAL,

      // Sarv Routes chi list mapping
      getPages: AppPages.routes,

      // Global Theme Configuration
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.surface, // Standard white background
        primaryColor: AppColors.primaryGreen, // Brand color
        
        // Custom Button Theme (Optional)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
