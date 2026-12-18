import 'package:firebase_database/firebase_database.dart';

import '../models/product_model.dart';

class ProductController {
  ProductController._();

  static final DatabaseReference productsRef = FirebaseDatabase.instance.ref('products');
  static final DatabaseReference wishlistsRef = FirebaseDatabase.instance.ref('wishlists');

  static Stream<List<ProductModel>> streamProducts() {
    return productsRef.onValue.map((event) {
      final data = event.snapshot.value;
      if (data == null || data is! Map) {
        return <ProductModel>[];
      }

      final items = <ProductModel>[];
      for (final entry in data.entries) {
        final value = entry.value;
        if (value is Map) {
          items.add(ProductModel.fromMap(value));
        }
      }

      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    });
  }

  static Stream<List<ProductModel>> streamWishlist(String uid) {
    return wishlistsRef.child(uid).onValue.map((event) {
      final data = event.snapshot.value;
      if (data == null || data is! Map) {
        return <ProductModel>[];
      }

      final items = <ProductModel>[];
      for (final entry in data.entries) {
        final value = entry.value;
        if (value is Map) {
          items.add(ProductModel.fromMap(value));
        }
      }

      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    });
  }

  static Future<void> addProduct({
    required String name,
    required double price,
    required String description,
    required String createdBy,
  }) async {
    final id = productsRef.push().key;
    if (id == null) {
      return;
    }

    final product = ProductModel(
      id: id,
      name: name,
      price: price,
      description: description,
      createdBy: createdBy,
      createdAt: DateTime.now().toIso8601String(),
    );

    await productsRef.child(id).set(product.toMap());
  }

  static Future<void> toggleWishlist(String uid, ProductModel product) async {
    final itemRef = wishlistsRef.child(uid).child(product.id);
    final snapshot = await itemRef.get();

    if (snapshot.exists) {
      await itemRef.remove();
      return;
    }

    await itemRef.set(product.toMap());
  }
}
