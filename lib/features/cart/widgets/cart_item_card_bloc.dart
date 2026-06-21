import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/shared/widgets/confirmation_dialog.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/config/app_theme.dart';
import '../../product_details/ui/product_details_screen.dart';
import '../models/cart_item.dart';
import '../bloc/bloc.dart';

class CartItemCardBloc extends StatelessWidget {
  final CartItem cartItem;

  const CartItemCardBloc({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(productId: cartItem.product.id),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  width: 70,
                  height: 70,
                  color: context.colors.lightGrey.withValues(alpha: 0.2),
                  child: CachedNetworkImage(
                    imageUrl: cartItem.product.thumbnail,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: context.colors.primary,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Icon(
                      Icons.image_outlined,
                      size: 28,
                      color: context.colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Product Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            cartItem.product.title,
                            style: AppTextStyles.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: context.colors.black,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        // Remove Button
                        GestureDetector(
                          onTap: () async {
                            final confirmed = await ConfirmationDialog.show(
                              context: context,
                              title: 'Remove Item',
                              message: 'Are you sure you want to remove this item from your cart?',
                              confirmText: 'Remove',
                              cancelText: 'Cancel',
                              icon: Icons.delete_outline,
                              isDangerous: true,
                            );

                            if (confirmed == true && context.mounted) {
                              context.read<CartBloc>().add(RemoveFromCart(cartItem.product.id));
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            child: Icon(
                              Icons.close,
                              size: 16,
                              color: context.colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      cartItem.product.category,
                      style: AppTextStyles.poppins(
                        fontSize: 10,
                        color: context.colors.grey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '₹${cartItem.product.price.toStringAsFixed(2)}',
                      style: AppTextStyles.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: context.colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Quantity Controls - Horizontal
          Row(
            children: [
              Text(
                'Qty:',
                style: AppTextStyles.poppins(
                  fontSize: 11,
                  color: context.colors.grey,
                ),
              ),
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: context.colors.lightGrey,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Decrement Button
                    GestureDetector(
                      onTap: cartItem.quantity > 1
                          ? () => context
                              .read<CartBloc>()
                              .add(DecrementQuantity(cartItem.product.id))
                          : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        child: Icon(
                          Icons.remove,
                          size: 14,
                          color: cartItem.quantity > 1
                              ? context.colors.black
                              : context.colors.grey,
                        ),
                      ),
                    ),

                    // Quantity Display
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: context.colors.lightGrey,
                            width: 1,
                          ),
                          right: BorderSide(
                            color: context.colors.lightGrey,
                            width: 1,
                          ),
                        ),
                      ),
                      child: Text(
                        '${cartItem.quantity}',
                        style: AppTextStyles.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: context.colors.black,
                        ),
                      ),
                    ),

                    // Increment Button
                    GestureDetector(
                      onTap: cartItem.quantity < cartItem.product.stock
                          ? () => context
                              .read<CartBloc>()
                              .add(IncrementQuantity(cartItem.product.id))
                          : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        child: Icon(
                          Icons.add,
                          size: 14,
                          color: cartItem.quantity < cartItem.product.stock
                              ? context.colors.black
                              : context.colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    );
  }
}
