import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:product_management_app/models/product.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  Future<String?> createProduct(Product product) async {
    try {
      await _firestore.collection(_collection).add(product.toFirestore());
      return null; 
    } catch (e) {
      return 'Failed to create product: ${e.toString()}';
    }
  }

  Query getUserProducts(String userId, {int limit = 10}) {
    return _firestore
        .collection(_collection)
        .where('createdBy', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .limit(limit);
  }

  Future<Product?> getProduct(String productId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(_collection)
          .doc(productId)
          .get();
      
      if (doc.exists) {
        return Product.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<String?> updateProduct(String productId, Product product) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(productId)
          .update(product.toFirestore());
      return null; 
    } catch (e) {
      return 'Failed to update product: ${e.toString()}';
    }
  }

  Future<String?> deleteProduct(String productId) async {
    try {
      await _firestore.collection(_collection).doc(productId).delete();
      return null;
    } catch (e) {
      return 'Failed to delete product: ${e.toString()}';
    }
  }

  Stream<List<Product>> getProductsStream(String userId) {
    return _firestore
        .collection(_collection)
        .where('createdBy', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Product.fromFirestore(doc))
            .toList());
  }
}