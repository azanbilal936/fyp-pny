import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../models/product_model.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),
      body: StreamBuilder<List<ProductModel>>(
        stream: ProductController.streamProducts(),
        builder: (context, snapshot) {
          final products = snapshot.data ?? <ProductModel>[];
          if (products.isEmpty) {
            return const Center(
              child: Text('No products yet'),
            );
          }

          return StreamBuilder<List<ProductModel>>(
            stream: user == null
                ? Stream<List<ProductModel>>.value(<ProductModel>[])
                : ProductController.streamWishlist(user.uid),
            builder: (context, wishlistSnapshot) {
              final wishlist = wishlistSnapshot.data ?? <ProductModel>[];
              final wishlistIds = wishlist.map((item) => item.id).toSet();

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: products.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final product = products[index];
                  final inWishlist = wishlistIds.contains(product.id);

                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 92,
                            height: 92,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Container(
                                color: Colors.grey.shade200,
                                child: Icon(
                                  Icons.image_outlined,
                                  color: Colors.grey.shade500,
                                  size: 34,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  product.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  product.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'PKR ${product.price.toStringAsFixed(0)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              inWishlist ? Icons.favorite : Icons.favorite_border,
                              color: inWishlist ? Colors.red : null,
                            ),
                            onPressed: user == null
                                ? null
                                : () async {
                                    await ProductController.toggleWishlist(
                                      user.uid,
                                      product,
                                    );
                                  },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
