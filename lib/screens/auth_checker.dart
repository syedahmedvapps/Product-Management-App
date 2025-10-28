import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_management_app/controllers/auth_controller.dart';
import 'package:product_management_app/controllers/product_controller.dart';
import 'package:product_management_app/screens/home_screen.dart';
import 'package:product_management_app/screens/login_screen.dart';

class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controllers (without permanent)
    final AuthController authController = Get.put(AuthController());
    Get.put(ProductController());

    return Obx(() {
      // Handle loading state first (Firebase takes a moment to check user)
      if (authController.user == null && !authController.isChecking.value) {
        return LoginScreen();
      } 
      if (authController.isChecking.value) {
        // Small loading indicator while Firebase finishes checking
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      } 
      // Logged in
      return HomeScreen();
    });
  }
}
