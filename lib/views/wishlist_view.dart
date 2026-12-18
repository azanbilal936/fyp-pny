import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../models/product_model.dart';

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
      ),
      body: user == null
          ? const Center(child: Text('Sign in first'))
          : StreamBuilder<List<ProductModel>>(
              stream: ProductController.streamWishlist(user.uid),
              builder: (context, snapshot) {
                final items = snapshot.data ?? <ProductModel>[];
                if (items.isEmpty) {
                  return const Center(
                    child: Text('No wishlist items yet'),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final product = items[index];
                    return Card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 180,
                            width: double.infinity,
                            color: Colors.grey.shade200,
                            child: Icon(
                              Icons.image_outlined,
                              color: Colors.grey.shade500,
                              size: 42,
                            ),
                          ),
                          ListTile(
                            title: Text(product.name),
                            subtitle: Text(
                              '${product.description}\nPKR ${product.price.toStringAsFixed(0)}',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () async {
                                await ProductController.toggleWishlist(
                                  user.uid,
                                  product,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
