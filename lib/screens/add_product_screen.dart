import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_management_app/controllers/product_controller.dart';
import 'package:product_management_app/utils/colors.dart';

class AddProductScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController();

  final ProductController productController = Get.find<ProductController>();

  AddProductScreen({super.key});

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
            ListTile(
              leading: const Icon(Icons.link, color: AppColors.spotifyGreen),
              title: const Text('Enter URL'),
              onTap: () {
                Get.back();
                _showUrlDialog();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUrlDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Enter Image URL'),
        content: TextField(
          controller: imageUrlController,
          decoration: const InputDecoration(
            hintText: 'https://example.com/image.jpg',
            prefixIcon: Icon(Icons.link),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() {
              final selectedImage = productController.selectedImage.value;
              final imageUrl = imageUrlController.text;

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
                    : imageUrl.isNotEmpty
                        ? Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  imageUrl,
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
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: IconButton(
                                  icon: const Icon(Icons.close,
                                      color: Colors.white),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.black54,
                                  ),
                                  onPressed: () {
                                    imageUrlController.clear();
                                  },
                                ),
                              ),
                            ],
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
                                  'Add Product Image',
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
              icon: const Icon(Icons.add_a_photo),
              label: const Text('Add Image'),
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
            Obx(
              () => ElevatedButton(
                onPressed: productController.isUploading.value
                    ? null
                    : () async {
                        // Validation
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

                        if (productController.selectedImage.value == null &&
                            imageUrlController.text.isEmpty) {
                          Get.snackbar(
                            'Error',
                            'Please add a product image',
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

                        await productController.createProduct(
                          name: nameController.text.trim(),
                          description: descriptionController.text.trim(),
                          price: price,
                          category: categoryController.text.trim(),
                          imageUrl: imageUrlController.text.trim(),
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
                        'CREATE PRODUCT',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
