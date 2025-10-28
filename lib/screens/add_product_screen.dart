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
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                prefixIcon:  Icon(Icons.inventory_2, color: AppColors.spotifyGreen),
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
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Price',
                prefixIcon: Icon(Icons.attach_money, color: AppColors.spotifyGreen),
              ),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: imageUrlController,
              decoration: const InputDecoration(
                labelText: 'Image URL',
                prefixIcon: Icon(Icons.image, color: AppColors.spotifyGreen),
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
            
            ElevatedButton(
              onPressed: () {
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
                
                productController.createProduct(
                  name: nameController.text.trim(),
                  description: descriptionController.text.trim(),
                  price: price,
                  category: categoryController.text.trim(),
                  imageUrl: imageUrlController.text.trim(),
                );
              },
              child: const Text(
                'CREATE PRODUCT',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}