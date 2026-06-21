import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/utils/snackbar_utils.dart';
import '../bloc/bloc.dart';

class CartSummaryBloc extends StatelessWidget {
  const CartSummaryBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state is! CartLoaded) {
          return const SizedBox.shrink();
        }

        final subtotal = state.totalPrice;
        final tax = subtotal * 0.1; // 10% tax
        final total = subtotal + tax;

        return Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  'PRICE DETAILS',
                  style: AppTextStyles.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: context.colors.black,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 10),

                // Subtotal
                _buildPriceRow(
                  context,
                  'Subtotal',
                  subtotal,
                ),
                const SizedBox(height: 6),

                // Tax
                _buildPriceRow(
                  context,
                  'Tax (10%)',
                  tax,
                ),
                const SizedBox(height: 10),

                Divider(color: context.colors.lightGrey),
                const SizedBox(height: 10),

                // Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Amount',
                      style: AppTextStyles.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: context.colors.black,
                      ),
                    ),
                    Text(
                      '₹${total.toStringAsFixed(2)}',
                      style: AppTextStyles.poppins(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: context.colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Checkout Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state.cartItems.isNotEmpty
                        ? () {
                            SnackbarUtils.showInfo(
                              context,
                              'Proceeding to checkout with ${state.cartItems.length} items',
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.colors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'PROCEED TO CHECKOUT',
                      style: AppTextStyles.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPriceRow(BuildContext context, String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.poppins(
            fontSize: 13,
            color: context.colors.grey,
          ),
        ),
        Text(
          '₹${amount.toStringAsFixed(2)}',
          style: AppTextStyles.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: context.colors.black,
          ),
        ),
      ],
    );
  }
}
