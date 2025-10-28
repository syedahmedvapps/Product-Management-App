import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_management_app/controllers/product_controller.dart';
import 'package:product_management_app/models/product.dart';
import 'package:product_management_app/utils/colors.dart';

class EditProductScreen extends StatelessWidget {
  final ProductController productController = Get.find<ProductController>();

  EditProductScreen({super.key});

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
    final TextEditingController imageUrlController = 
        TextEditingController(text: product.imageUrl);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Product'),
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
                prefixIcon: Icon(Icons.inventory_2, color: AppColors.spotifyGreen),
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
                
                productController.updateProduct(
                  id: product.id,
                  name: nameController.text.trim(),
                  description: descriptionController.text.trim(),
                  price: price,
                  category: categoryController.text.trim(),
                  imageUrl: imageUrlController.text.trim(),
                  createdAt: product.createdAt,
                );
              },
              child: const Text(
                'UPDATE PRODUCT',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            OutlinedButton(
              onPressed: () => Get.back(),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.textTertiary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'CANCEL',
                style:  TextStyle(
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