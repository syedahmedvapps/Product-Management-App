import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:product_management_app/services/auth_service.dart';
import 'package:product_management_app/utils/colors.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  final Rx<User?> _user = Rx<User?>(null);
  
  // Getters
  User? get user => _user.value;
  bool get isLoggedIn => _user.value != null;

  @override
  void onInit() {
    super.onInit();
    // Listen to auth state changes
    _user.bindStream(_authService.authStateChanges);
  }

  // Sign up method
  Future<void> signUp(String email, String password) async {
    String? error = await _authService.signUp(email, password);
    if (error != null) {
      Get.snackbar(
        'Sign Up Failed',
        error,
        backgroundColor: AppColors.error,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.offAllNamed('/home');
      Get.snackbar(
        'Success',
        'Account created successfully!',
        backgroundColor: AppColors.success,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Sign in method
  Future<void> signIn(String email, String password) async {
    String? error = await _authService.signIn(email, password);
    if (error != null) {
      Get.snackbar(
        'Login Failed',
        error,
        backgroundColor: AppColors.error,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.offAllNamed('/home');
    }
  }

  // Reset password method
  Future<void> resetPassword(String email) async {
    String? error = await _authService.resetPassword(email);
    if (error != null) {
      Get.snackbar(
        'Error',
        error,
        backgroundColor: AppColors.error,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.back();
      Get.snackbar(
        'Success',
        'Password reset email sent!',
        backgroundColor: AppColors.success,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Sign out method
  Future<void> signOut() async {
    await _authService.signOut();
    Get.offAllNamed('/login');
  }
}