import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_management_app/controllers/auth_controller.dart';
import 'package:product_management_app/controllers/product_controller.dart';
import 'package:product_management_app/models/product.dart';
import 'package:product_management_app/utils/colors.dart';
import 'package:product_management_app/widgets/product_Card.dart';

class HomeScreen extends StatelessWidget {
  final ProductController productController = Get.find<ProductController>();
  final AuthController authController = Get.find<AuthController>();

   HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Get.dialog(
                AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        authController.signOut();
                      },
                      child: const Text(
                        'Logout',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      
      body: Obx(() {
        if (productController.isLoading.value && 
            productController.products.isEmpty) {
          return const Center(
            child:  CircularProgressIndicator(
              color: AppColors.spotifyGreen,
            ),
          );
        }
        
        if (productController.products.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: 100,
                  color: AppColors.textTertiary,
                ),
                SizedBox(height: 16),
                Text(
                  'No products yet',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Tap the + button to add your first product',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          );
        }
        
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: productController.products.length,
          itemBuilder: (context, index) {
            Product product = productController.products[index];
            return ProductCard(product: product);
          },
        );
      }),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/add-product'),
        backgroundColor: AppColors.spotifyGreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}