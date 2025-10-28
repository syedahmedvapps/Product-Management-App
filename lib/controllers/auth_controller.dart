import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:product_management_app/services/auth_service.dart';
import 'package:product_management_app/utils/colors.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  final RxBool isLoading = false.obs;
  final RxBool isChecking = true.obs;

  User? get user => AuthService().currentUser;
  bool get isLoggedIn => AuthService().currentUser != null;

  @override
  void onInit() {
    super.onInit();
  _authService.authStateChanges.listen((User? u) {
      isChecking.value = false; 
    });
  }

  Future<void> signUp(String email, String password) async {
    try {
      isLoading.value = true;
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
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      isLoading.value = true; // start loader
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
    } finally {
      isLoading.value = false;
    }
  }

  void resetPassword(String email) async {
    try {
      isLoading.value = true;

      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

      Get.snackbar(
        'Success',
        'Reset link sent to $email',
        backgroundColor: AppColors.success,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: AppColors.error,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    Get.offAllNamed('/login');
  }
}
