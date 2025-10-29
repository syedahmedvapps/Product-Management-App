import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_management_app/controllers/auth_controller.dart';
import 'package:product_management_app/screens/home_screen.dart';
import 'package:product_management_app/screens/login_screen.dart';

class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.put(AuthController());

    return Obx(() {
      if (authController.user == null && !authController.isChecking.value) {
        return LoginScreen();
      }
      if (authController.isChecking.value) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }
      return const HomeScreen();
    });
  }
}
