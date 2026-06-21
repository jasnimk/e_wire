import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/shared/widgets/custom_app_bar.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/shared/widgets/dialog_box.dart';
import '../bloc/bloc.dart';
import '../widgets/cart_item_card_bloc.dart';
import '../widgets/cart_summary_bloc.dart';
import '../widgets/empty_cart_view.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'My Cart',
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              if (state is! CartLoaded || state.cartItems.isEmpty) {
                return const SizedBox();
              }
              return TextButton(
                onPressed: () {
                  DialogBox.show(
                    context: context,
                    title: "Clear Cart",
                    message:
                        "Are you sure you want to remove all items from your cart?",
                    confirmText: "Clear",
                    cancelText: "Cancel",
                    onConfirm: () {
                      context.read<CartBloc>().add(const ClearCart());
                    },
                  );
                },
                child: Text(
                  'Clear',
                  style: AppTextStyles.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.getPriceColor(context),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: context.colors.primary,
              ),
            );
          }

          if (state is! CartLoaded || state.cartItems.isEmpty) {
            return const EmptyCartView();
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            itemCount: state.cartItems.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              if (index == state.cartItems.length) {
                return const CartSummaryBloc();
              }
              final cartItem = state.cartItems[index];
              return CartItemCardBloc(cartItem: cartItem);
            },
          );
        },
      ),
    );
  }
}
