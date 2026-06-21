import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_theme.dart';
import '../../../features/products/models/product_model.dart';
import '../../../features/product_details/ui/product_details_screen.dart';
import '../../../features/cart/bloc/bloc.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool enableHero;

  const ProductCard({
    super.key,
    required this.product,
    this.enableHero = true,
  });

  @override
  Widget build(BuildContext context) {
    

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(productId: product.id),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: context.colors.lightGrey.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Expanded(
              child: Stack(
                children: [
                  // Product Image
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(10),
                    ),
                    child: Container(
                      color: context.colors.lightGrey.withValues(alpha: 0.3),
                      child: enableHero
                          ? Hero(
                              tag: 'product-${product.id}',
                              child: CachedNetworkImage(
                                imageUrl: product.thumbnail,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: context.colors.primary,
                                  ),
                                ),
                                errorWidget: (context, url, error) => Center(
                                  child: Icon(
                                    Icons.image_outlined,
                                    size: 32,
                                    color: context.colors.grey,
                                  ),
                                ),
                              ),
                            )
                          : CachedNetworkImage(
                              imageUrl: product.thumbnail,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: context.colors.primary,
                                ),
                              ),
                              errorWidget: (context, url, error) => Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 32,
                                  color: context.colors.grey,
                                ),
                              ),
                            ),
                    ),
                  ),

                  // Discount Badge
                  if (product.discountPercentage > 0)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.secondary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '-${product.discountPercentage.toStringAsFixed(0)}%',
                          style: AppTextStyles.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Info Section
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                      color: context.colors.black,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Rating and Price Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Rating
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 11,
                            color: const Color(0xFFFFB300),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            product.rating.toStringAsFixed(1),
                            style: AppTextStyles.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: context.colors.grey,
                            ),
                          ),
                        ],
                      ),

                      // Price
                      Text(
                        '₹${product.price.toStringAsFixed(2)}',
                        style: AppTextStyles.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.colors.black,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // Add to Cart Controls
                  BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      if (state is! CartLoaded) {
                        return const SizedBox(height: 32);
                      }

                      final isInCart = state.isInCart(product.id);
                      final quantity = state.getQuantity(product.id);

                      if (!isInCart) {
                        // Add to Cart Button
                        return GestureDetector(
                          onTap: () {
                            context.read<CartBloc>().add(AddToCart(product));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Added to cart'),
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                                margin: const EdgeInsets.all(16),
                              ),
                            );
                          },
                          child: Container(
                            height: 28,
                            decoration: BoxDecoration(
                              color: context.colors.primary,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_shopping_cart_rounded,
                                  size: 14,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  'Add',
                                  style: AppTextStyles.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      } else {
                        // Quantity Controls
                        return Container(
                          height: 28,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: context.colors.primary,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: [
                              // Remove Button
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    if (quantity > 1) {
                                      context.read<CartBloc>().add(
                                            UpdateQuantity(product.id, quantity - 1),
                                          );
                                    } else {
                                      context.read<CartBloc>().add(
                                            RemoveFromCart(product.id),
                                          );
                                    }
                                  },
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Icon(
                                      quantity > 1 ? Icons.remove : Icons.delete_outline,
                                      size: 14,
                                      color: context.colors.black,
                                    ),
                                  ),
                                ),
                              ),

                              // Quantity
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  '$quantity',
                                  style: AppTextStyles.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: context.colors.black,
                                  ),
                                ),
                              ),

                              // Add Button
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    context.read<CartBloc>().add(
                                          UpdateQuantity(product.id, quantity + 1),
                                        );
                                  },
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Icon(
                                      Icons.add,
                                      size: 14,
                                      color: context.colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
