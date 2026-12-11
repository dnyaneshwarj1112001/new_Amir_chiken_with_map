// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

import 'package:meatzo/screens/shop/productdetailstpage.dart'; // Import ProductDetailList

class Categories extends StatelessWidget {
  final List<CategoryEntity> categories;

  const Categories({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
        child: GridView.builder(
          padding: EdgeInsets.only(top: 12),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          // Display up to 4 categories in the grid, or fewer if less are available.
          itemCount: categories.length > 4 ? 4 : categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 170, // Height of each grid item
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final category = categories[index]; // Get the current category data

            return InkWell(
              onTap: () {
                // Navigate to ProductDetailList when a category is tapped
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailList(
                        categoryId: category.id,
                        categoryName: category.name
                        ),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.08),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16)),
                        child: CachedNetworkImage(
                          imageUrl: category.image,
                          httpHeaders: const {'Connection': 'close'},
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Center(
                            child: SingleChildScrollView(),
                          ),
                          errorWidget: (context, url, error) => const Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                          ),
                        )),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        category.name, 
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
