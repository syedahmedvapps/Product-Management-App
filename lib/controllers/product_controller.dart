import 'package:get/get.dart';
import 'package:product_management_app/controllers/auth_controller.dart';
import 'package:product_management_app/models/product.dart';
import 'package:product_management_app/services/product_service.dart';
import 'package:product_management_app/utils/colors.dart';

class ProductController extends GetxController {
  final ProductService _productService = ProductService();
  final AuthController _authController = Get.find<AuthController>();
  
  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final Rx<Product?> currentProduct = Rx<Product?>(null);

  @override
  void onInit() {
    super.onInit();
    if (_authController.isLoggedIn) {
      loadProducts();
    }
  }

  void loadProducts() {
    if (_authController.user == null) return;
    
    isLoading.value = true;
    _productService
        .getProductsStream(_authController.user!.uid)
        .listen((productList) {
      products.value = productList;
      isLoading.value = false;
    });
  }

  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required String category,
    required String imageUrl,
  }) async {
    if (_authController.user == null) return;

    Product product = Product(
      id: '',
      name: name,
      description: description,
      price: price,
      category: category,
      imageUrl: imageUrl,
      createdBy: _authController.user!.uid,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    String? error = await _productService.createProduct(product);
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
        'Product created successfully!',
        backgroundColor: AppColors.success,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required String category,
    required String imageUrl,
    required DateTime createdAt,
  }) async {
    if (_authController.user == null) return;

    Product product = Product(
      id: id,
      name: name,
      description: description,
      price: price,
      category: category,
      imageUrl: imageUrl,
      createdBy: _authController.user!.uid,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );

    String? error = await _productService.updateProduct(id, product);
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
        'Product updated successfully!',
        backgroundColor: AppColors.success,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> deleteProduct(String productId) async {
    String? error = await _productService.deleteProduct(productId);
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
        'Product deleted successfully!',
        backgroundColor: AppColors.success,
        colorText: AppColors.textPrimary,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void setCurrentProduct(Product product) {
    currentProduct.value = product;
  }
}