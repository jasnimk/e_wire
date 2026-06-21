import 'package:flutter/material.dart';

import '../../../features/products/models/product_model.dart';
import '../../../features/product_details/ui/product_details_screen.dart';
import 'product_card_widgets/product_image.dart';
import 'product_card_widgets/product_info.dart';
import 'bouncing_widget.dart';

class ProductCardBloc extends StatelessWidget {
  final Product product;
  final String? heroTag;

  const ProductCardBloc({super.key, required this.product, this.heroTag});

  @override
  Widget build(BuildContext context) {
    return BouncingWidget(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(productId: product.id),
          ),
        );
      },
      child: Card(
        elevation: Theme.of(context).brightness == Brightness.dark ? 4 : 2,
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              flex: 7,
              child: ProductImage(product: product, heroTag: heroTag),
            ),
            Flexible(flex: 6, child: ProductInfo(product: product)),
          ],
        ),
      ),
    );
  }
}
