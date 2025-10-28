import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:product_management_app/firebase_options.dart';
import 'package:product_management_app/screens/add_product_screen.dart';
import 'package:product_management_app/screens/auth_checker.dart';
import 'package:product_management_app/screens/edit_product_screen.dart';
import 'package:product_management_app/screens/forgot_password_Screen.dart';
import 'package:product_management_app/screens/home_screen.dart';
import 'package:product_management_app/screens/login_screen.dart';
import 'package:product_management_app/screens/product_details_screen.dart';
import 'package:product_management_app/screens/sign_up_screen.dart';
import 'package:product_management_app/utils/colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ProductManagementApp());
}
class ProductManagementApp extends StatelessWidget {
  const ProductManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Product Manager',
      debugShowCheckedModeBanner: false,
      
      // Dark theme with Spotify-inspired green
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColors.spotifyGreen,
        scaffoldBackgroundColor: AppColors.darkBackground,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.spotifyGreen,
          secondary: AppColors.spotifyGreen,
          surface: AppColors.cardBackground,
        ),
        cardColor: AppColors.cardBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkBackground,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.cardBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.spotifyGreen, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.spotifyGreen,
            foregroundColor: AppColors.textPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      
      home: const AuthChecker(),
      
      getPages: [
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/signup', page: () => SignupScreen()),
        GetPage(name: '/forgot-password', page: () => ForgotPasswordScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
        GetPage(name: '/product-detail', page: () => ProductDetailScreen()),
        GetPage(name: '/add-product', page: () => AddProductScreen()),
        GetPage(name: '/edit-product', page: () => EditProductScreen()),
      ],
    );
  }
}
