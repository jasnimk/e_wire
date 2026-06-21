import 'package:flutter/material.dart';
import 'shimmer_base.dart';

/// Shimmer loading effect for product cards
class ProductCardShimmer extends StatelessWidget {
  const ProductCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerBase(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ShimmerBox(
              width: double.infinity,
              height: 130,
              borderRadius: BorderRadius.circular(6),
            ),
            const SizedBox(height: 8),

            // Product Title
            const ShimmerBox(
              width: double.infinity,
              height: 12,
            ),
            const SizedBox(height: 6),

            // Rating and Price Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const ShimmerBox(
                  width: 50,
                  height: 10,
                ),
                const ShimmerBox(
                  width: 45,
                  height: 14,
                ),
              ],
            ),
            const SizedBox(height: 6),

            // Add to cart button
            ShimmerBox(
              width: double.infinity,
              height: 28,
              borderRadius: BorderRadius.circular(6),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grid view of product card shimmers
class ProductGridShimmer extends StatelessWidget {
  final int itemCount;

  const ProductGridShimmer({
    super.key,
    this.itemCount = 6,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.68,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) => const ProductCardShimmer(),
    );
  }
}
