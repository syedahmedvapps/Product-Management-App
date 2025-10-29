import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:product_management_app/controllers/auth_controller.dart';
import 'package:product_management_app/models/product.dart';
import 'package:product_management_app/services/image_upload_service.dart';
import 'package:product_management_app/services/product_service.dart';
import 'package:product_management_app/utils/colors.dart';

class ProductController extends GetxController {
  final ProductService _productService = ProductService();
  final ImgBBService _imgbbService = ImgBBService();
  final AuthController _authController = Get.find<AuthController>();

  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isUploading = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final Rx<Product?> currentProduct = Rx<Product?>(null);
  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxString searchQuery = ''.obs;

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

    _productService.getProductsStream(_authController.user!.uid).listen(
      (productList) {
        products.value = productList;
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        log("Error loading products: $error");
      },
    );
  }

  Future<void> pickImageFromGallery() async {
    File? image = await _imgbbService.pickImageFromGallery();
    if (image != null) {
      selectedImage.value = image;
    }
  }

  Future<void> pickImageFromCamera() async {
    File? image = await _imgbbService.pickImageFromCamera();
    if (image != null) {
      selectedImage.value = image;
    }
  }

  void clearSelectedImage() {
    selectedImage.value = null;
    uploadProgress.value = 0.0;
  }

  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required String category,
    String? imageUrl,
  }) async {
    if (_authController.user == null) return;

    isUploading.value = true;
    uploadProgress.value = 0.0;
    String finalImageUrl = imageUrl ?? '';

    try {
      if (selectedImage.value != null) {
        String? uploadedUrl = await _imgbbService.uploadImageWithProgress(
          selectedImage.value!,
          (progress) {
            uploadProgress.value = progress;
          },
        );

        if (uploadedUrl == null) {
          Get.snackbar(
            'Upload Failed',
            'Failed to upload image. Please check your internet connection.',
            backgroundColor: AppColors.error,
            colorText: AppColors.textPrimary,
            snackPosition: SnackPosition.BOTTOM,
          );
          isUploading.value = false;
          uploadProgress.value = 0.0;
          return;
        }

        finalImageUrl = uploadedUrl;
      }

      Product product = Product(
        id: '',
        name: name,
        description: description,
        price: price,
        category: category,
        imageUrl: finalImageUrl,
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
        selectedImage.value = null;
        uploadProgress.value = 0.0;
        Get.back();
        Get.snackbar(
          'Success',
          'Product created successfully!',
          backgroundColor: AppColors.success,
          colorText: AppColors.textPrimary,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } finally {
      isUploading.value = false;
    }
  }

  Future<void> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required String category,
    required String oldImageUrl,
    String? newImageUrl,
    required DateTime createdAt,
  }) async {
    if (_authController.user == null) return;

    isUploading.value = true;
    uploadProgress.value = 0.0;
    String finalImageUrl = newImageUrl ?? oldImageUrl;

    try {
      if (selectedImage.value != null) {
        String? uploadedUrl = await _imgbbService.uploadImageWithProgress(
          selectedImage.value!,
          (progress) {
            uploadProgress.value = progress;
          },
        );

        if (uploadedUrl != null) {
          finalImageUrl = uploadedUrl;
        }
      }

      Product updatedProduct = Product(
        id: id,
        name: name,
        description: description,
        price: price,
        category: category,
        imageUrl: finalImageUrl,
        createdBy: _authController.user!.uid,
        createdAt: createdAt,
        updatedAt: DateTime.now(),
      );

      String? error = await _productService.updateProduct(id, updatedProduct);

      if (error != null) {
        Get.snackbar(
          'Error',
          error,
          backgroundColor: AppColors.error,
          colorText: AppColors.textPrimary,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        selectedImage.value = null;
        uploadProgress.value = 0.0;
        currentProduct.value = updatedProduct;

        int index = products.indexWhere((p) => p.id == id);
        if (index != -1) {
          products[index] = updatedProduct;
          products.refresh();
        }

        Get.back();
        Get.snackbar(
          'Success',
          'Product updated successfully!',
          backgroundColor: AppColors.success,
          colorText: AppColors.textPrimary,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } finally {
      isUploading.value = false;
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

  void searchProducts(String query) {
    searchQuery.value = query;
    if (_authController.user == null) return;

    _productService
        .searchProducts(_authController.user!.uid, query)
        .listen((productList) {
      products.value = productList;
    });
  }

  void filterByCategory(String category) {
    if (_authController.user == null) return;

    _productService
        .getProductsByCategory(_authController.user!.uid, category)
        .listen((productList) {
      products.value = productList;
    });
  }

  void resetFilters() {
    searchQuery.value = '';
    loadProducts();
  }
}
