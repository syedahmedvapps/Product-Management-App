import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_management_app/controllers/product_controller.dart';
import 'package:product_management_app/models/product.dart';
import 'package:product_management_app/utils/colors.dart';

class EditProductScreen extends StatelessWidget {
  final ProductController productController = Get.find<ProductController>();

  EditProductScreen({super.key});

  void _showImageSourceDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Choose Image Source'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library,
                  color: AppColors.spotifyGreen),
              title: const Text('Gallery'),
              onTap: () {
                Get.back();
                productController.pickImageFromGallery();
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.camera_alt, color: AppColors.spotifyGreen),
              title: const Text('Camera'),
              onTap: () {
                Get.back();
                productController.pickImageFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Product? product = productController.currentProduct.value;

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Edit Product')),
        body: const Center(child: Text('Product not found')),
      );
    }

    final TextEditingController nameController =
        TextEditingController(text: product.name);
    final TextEditingController descriptionController =
        TextEditingController(text: product.description);
    final TextEditingController priceController =
        TextEditingController(text: product.price.toString());
    final TextEditingController categoryController =
        TextEditingController(text: product.category);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Product'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() {
              final selectedImage = productController.selectedImage.value;

              return Container(
                height: 200,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.spotifyGreen.withOpacity(0.3),
                  ),
                ),
                child: selectedImage != null
                    ? Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              selectedImage,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton(
                              icon:
                                  const Icon(Icons.close, color: Colors.white),
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.black54,
                              ),
                              onPressed: () {
                                productController.clearSelectedImage();
                              },
                            ),
                          ),
                        ],
                      )
                    : product.imageUrl.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              product.imageUrl,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 50,
                                    color: AppColors.textTertiary,
                                  ),
                                );
                              },
                            ),
                          )
                        : const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_photo_alternate,
                                  size: 60,
                                  color: AppColors.textTertiary,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'No Image',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
              );
            }),
            const SizedBox(height: 16),

            OutlinedButton.icon(
              onPressed: _showImageSourceDialog,
              icon: const Icon(Icons.edit),
              label: const Text('Change Image'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.spotifyGreen,
                side: const BorderSide(color: AppColors.spotifyGreen),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
            const SizedBox(height: 24),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                prefixIcon:
                    Icon(Icons.inventory_2, color: AppColors.spotifyGreen),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: categoryController,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category, color: AppColors.spotifyGreen),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: priceController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Price',
                prefixIcon:
                    Icon(Icons.attach_money, color: AppColors.spotifyGreen),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Description',
                alignLabelWithHint: true,
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 70),
                  child: Icon(Icons.description, color: AppColors.spotifyGreen),
                ),
              ),
            ),
            const SizedBox(height: 32),

            Obx(() {
              if (productController.isUploading.value) {
                return Column(
                  children: [
                    LinearProgressIndicator(
                      value: productController.uploadProgress.value,
                      backgroundColor: AppColors.cardBackground,
                      color: AppColors.spotifyGreen,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Uploading: ${(productController.uploadProgress.value * 100).toInt()}%',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 16),
                  ],
                );
              }
              return const SizedBox.shrink();
            }),

            Obx(() => ElevatedButton(
                  onPressed: productController.isUploading.value
                      ? null
                      : () {
                          if (nameController.text.isEmpty ||
                              categoryController.text.isEmpty ||
                              priceController.text.isEmpty ||
                              descriptionController.text.isEmpty) {
                            Get.snackbar(
                              'Error',
                              'Please fill in all required fields',
                              backgroundColor: AppColors.error,
                              colorText: AppColors.textPrimary,
                              snackPosition: SnackPosition.BOTTOM,
                            );
                            return;
                          }

                          double? price = double.tryParse(priceController.text);
                          if (price == null || price <= 0) {
                            Get.snackbar(
                              'Error',
                              'Please enter a valid price',
                              backgroundColor: AppColors.error,
                              colorText: AppColors.textPrimary,
                              snackPosition: SnackPosition.BOTTOM,
                            );
                            return;
                          }

                          productController.updateProduct(
                            id: product.id,
                            name: nameController.text.trim(),
                            description: descriptionController.text.trim(),
                            price: price,
                            category: categoryController.text.trim(),
                            oldImageUrl: product.imageUrl,
                            createdAt: product.createdAt,
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: productController.isUploading.value
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'UPDATE PRODUCT',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                )),
            const SizedBox(height: 16),

            OutlinedButton(
              onPressed: () {
                productController.clearSelectedImage();
                Get.back();
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.textTertiary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'CANCEL',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
