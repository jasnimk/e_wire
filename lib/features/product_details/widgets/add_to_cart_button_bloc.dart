import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/config/app_text_styles.dart';
import '../../cart/bloc/bloc.dart' as cart_bloc;
import '../../products/models/product_model.dart';

class AddToCartButtonWidget extends StatelessWidget {
  final Product product;

  const AddToCartButtonWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final bool isAvailable = product.stock > 0;

    return BlocBuilder<cart_bloc.CartBloc, cart_bloc.CartState>(
      builder: (context, state) {
        if (state is! cart_bloc.CartLoaded) {
          return const SizedBox.shrink();
        }

        final bool isInCart = state.isInCart(product.id);
        final int quantity = state.getQuantity(product.id);

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: isInCart
                ? Row(
                    children: [
                      // Quantity controls
                      Container(
                        height: 36,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppTheme.getPrimaryColor(context).withValues(alpha: 0.3),
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Decrease button
                            GestureDetector(
                              onTap: () {
                                if (quantity > 1) {
                                  context.read<cart_bloc.CartBloc>().add(
                                        cart_bloc.UpdateQuantity(product.id, quantity - 1),
                                      );
                                } else {
                                  context.read<cart_bloc.CartBloc>().add(
                                        cart_bloc.RemoveFromCart(product.id),
                                      );
                                }
                              },
                              child: Container(
                                width: 34,
                                height: 36,
                                alignment: Alignment.center,
                                child: Icon(
                                  quantity > 1 ? Icons.remove : Icons.delete_outline,
                                  size: 16,
                                  color: AppTheme.getPrimaryColor(context),
                                ),
                              ),
                            ),
                            // Quantity display
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              alignment: Alignment.center,
                              child: Text(
                                '$quantity',
                                style: AppTextStyles.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            // Increase button
                            GestureDetector(
                              onTap: () {
                                if (quantity < product.stock) {
                                  context.read<cart_bloc.CartBloc>().add(
                                        cart_bloc.UpdateQuantity(product.id, quantity + 1),
                                      );
                                }
                              },
                              child: Container(
                                width: 34,
                                height: 36,
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.add,
                                  size: 16,
                                  color: AppTheme.getPrimaryColor(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      // View Cart button
                      Expanded(
                        child: SizedBox(
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).popUntil((route) => route.isFirst);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.getPrimaryColor(context),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              padding: EdgeInsets.zero,
                            ),
                            child: Text(
                              'View Cart',
                              style: AppTextStyles.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox(
                    height: 36,
                    child: ElevatedButton(
                      onPressed: isAvailable
                          ? () {
                              context
                                  .read<cart_bloc.CartBloc>()
                                  .add(cart_bloc.AddToCart(product));
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isAvailable
                            ? AppTheme.getPrimaryColor(context)
                            : Colors.grey,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Text(
                        isAvailable ? 'Add to Cart' : 'Out of Stock',
                        style: AppTextStyles.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }
}
