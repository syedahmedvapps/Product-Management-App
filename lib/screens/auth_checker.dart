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
    Get.put(AuthController());
    Get.put(ProductController());

    return GetX<AuthController>(
      builder: (controller) {
        if (controller.user == null && controller.isLoggedIn == false) {
          return LoginScreen();
        } else if (controller.isLoggedIn) {
          return HomeScreen();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
