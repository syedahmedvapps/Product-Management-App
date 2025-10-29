import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:product_management_app/models/product.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  Future<String?> createProduct(Product product) async {
    try {
      DocumentReference doc =
          await _firestore.collection(_collection).add(product.toFirestore());

      await doc.update({'id': doc.id});
      return null;
    } catch (e) {
      return 'Failed to create product: ${e.toString()}';
    }
  }

  Future<Product?> getProduct(String productId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection(_collection).doc(productId).get();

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
        .map((snapshot) =>
            snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList());
  }

  Future<List<Product>> getPaginatedProducts(
    String userId, {
    int limit = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection(_collection)
          .where('createdBy', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .limit(limit);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      QuerySnapshot snapshot = await query.get();
      return snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
    } catch (e) {
      return [];
    }
  }

  Stream<List<Product>> searchProducts(String userId, String searchTerm) {
    return _firestore
        .collection(_collection)
        .where('createdBy', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      List<Product> products =
          snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();

      if (searchTerm.isEmpty) return products;

      String lowerSearch = searchTerm.toLowerCase();
      return products
          .where((product) =>
              product.name.toLowerCase().contains(lowerSearch) ||
              product.category.toLowerCase().contains(lowerSearch) ||
              product.description.toLowerCase().contains(lowerSearch))
          .toList();
    });
  }

  Stream<List<Product>> getProductsByCategory(String userId, String category) {
    return _firestore
        .collection(_collection)
        .where('createdBy', isEqualTo: userId)
        .where('category', isEqualTo: category)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList());
  }
}
