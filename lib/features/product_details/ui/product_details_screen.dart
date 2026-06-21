import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/shared/widgets/shimmer/shimmers.dart';
import '../../../core/utils/empty_state.dart';
import '../bloc/bloc.dart';
import '../widgets/add_to_cart_button_bloc.dart';
import '../widgets/product_description_section.dart';
import '../widgets/product_image_header.dart';
import '../widgets/product_info_section.dart';
import '../widgets/product_price_section.dart';
import '../widgets/similar_products_section.dart';
import '../../products/repository/products_repository.dart';

class ProductDetailsScreen extends StatelessWidget {
  final int productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductDetailsBloc(
        repository: ProductsRepository(),
      )..add(LoadProductDetails(productId)),
      child: Scaffold(
        body: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
          builder: (context, state) {
            if (state is ProductDetailsLoading) {
              return const ProductDetailsShimmer();
            }

            if (state is ProductDetailsError) {
              return Center(
                child: EmptyState(
                  message: 'Failed to load product',
                  subtitle: 'Something went wrong while loading product details',
                  size: 140,
                  onRetry: () {
                    context
                        .read<ProductDetailsBloc>()
                        .add(LoadProductDetails(productId));
                  },
                ),
              );
            }

            if (state is ProductDetailsLoaded) {
              final product = state.product;

              return CustomScrollView(
                slivers: [
                  // Product Image Header with Hero Animation
                  ProductImageHeader(
                    productId: product.id,
                    images: product.images,
                  ),

                  // Product Details Content
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Info (Category, Title, Brand, Rating, Stock)
                          ProductInfoSection(product: product),
                          const SizedBox(height: 12),

                          // Price Section
                          ProductPriceSection(
                            price: product.price,
                            discountPercentage: product.discountPercentage,
                          ),
                          const SizedBox(height: 12),

                          // Description and Tags
                          ProductDescriptionSection(
                            description: product.description,
                            tags: product.tags,
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // Similar Products Section
                  SliverToBoxAdapter(
                    child: SimilarProductsSection(
                      category: product.category,
                      currentProductId: product.id,
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              );
            }

            return const Center(
              child: EmptyState(
                message: 'Product not found',
                subtitle: 'This product may have been removed or is unavailable',
                size: 140,
              ),
            );
          },
        ),
        bottomNavigationBar: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
          builder: (context, state) {
            if (state is ProductDetailsLoaded) {
              return AddToCartButtonWidget(product: state.product);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
