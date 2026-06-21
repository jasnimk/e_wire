import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/shared/widgets/product_card.dart';
import '../../products/bloc/bloc.dart';

class SimilarProductsSection extends StatelessWidget {
  final String category;
  final int currentProductId;

  const SimilarProductsSection({
    super.key,
    required this.category,
    required this.currentProductId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        if (state is! ProductsLoaded) {
          return const SizedBox.shrink();
        }

        final similarProducts = state.products
            .where((p) => p.category == category && p.id != currentProductId)
            .take(4)
            .toList();

        if (similarProducts.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Similar Products',
                style: AppTextStyles.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 235,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: similarProducts.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 160,
                    margin: EdgeInsets.only(
                      right: index < similarProducts.length - 1 ? 10 : 0,
                    ),
                    child: ProductCard(
                      product: similarProducts[index],
                      enableHero: false,
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
