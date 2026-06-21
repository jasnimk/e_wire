import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/shared/widgets/app_loader.dart';
import '../../../core/shared/widgets/custom_app_bar.dart';
import '../../../core/shared/widgets/product_card.dart';
import '../../../core/shared/widgets/shimmer/shimmers.dart';
import '../../../core/utils/empty_state.dart';
import '../../../core/shared/widgets/staggered_animation.dart';
import '../bloc/bloc.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/category_filter_widget.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showScrollToTop = false;

  @override
  void initState() {
    super.initState();

    // Scroll listeners
    _scrollController.addListener(() {
      // Pagination listener
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<ProductsBloc>().add(const LoadMoreProducts());
      }

      // Show/hide scroll to top button
      if (_scrollController.offset >= 400 && !_showScrollToTop) {
        setState(() => _showScrollToTop = true);
      } else if (_scrollController.offset < 400 && _showScrollToTop) {
        setState(() => _showScrollToTop = false);
      }
    });
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Explore Products'),
      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 300),
        offset: _showScrollToTop ? Offset.zero : const Offset(0, 2),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _showScrollToTop ? 1.0 : 0.0,
          child: _showScrollToTop
              ? FloatingActionButton(
                  tooltip: "Scroll to top!",
                  mini: true,
                  backgroundColor: AppTheme.getPrimaryColor(context),
                  onPressed: _scrollToTop,
                  elevation: 4,
                  child: Icon(
                    Icons.keyboard_arrow_up,
                    size: 28,
                    color: AppTheme.getTextPrimaryColor(context),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ),
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          // Loading initial products
          if (state is ProductsLoading) {
            return const ProductGridShimmer(itemCount: 6);
          }

          // Error state
          if (state is ProductsError) {
            return Center(
              child: EmptyState(
                message: 'Unable to load products',
                subtitle: 'Check your connection and try again',
                size: 140,
                onRetry: () {
                  context.read<ProductsBloc>().add(const RefreshProducts());
                },
              ),
            );
          }

          // Loaded state
          if (state is ProductsLoaded) {
            // Empty product list
            if (state.products.isEmpty) {
              return Column(
                children: [
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SearchBarWidget(
                      onSearch: (query) {
                        context.read<ProductsBloc>().add(SearchProducts(query));
                      },
                      onClear: () {
                        context.read<ProductsBloc>().add(const ClearFilters());
                      },
                      initialQuery: state.searchQuery,
                    ),
                  ),
                  const SizedBox(height: 12),
                  CategoryFilterWidget(
                    categories: state.categories,
                    selectedCategory: state.selectedCategory,
                    onCategorySelected: (category) {
                      context
                          .read<ProductsBloc>()
                          .add(FilterByCategory(category));
                    },
                    isLoading: false,
                  ),
                  const Expanded(
                    child:
                        Center(child: EmptyState(message: 'No products found')),
                  ),
                ],
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ProductsBloc>().add(const RefreshProducts());
              },
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  // Search Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      child: SearchBarWidget(
                        onSearch: (query) {
                          context
                              .read<ProductsBloc>()
                              .add(SearchProducts(query));
                        },
                        onClear: () {
                          context
                              .read<ProductsBloc>()
                              .add(const ClearFilters());
                        },
                        initialQuery: state.searchQuery,
                      ),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: CategoryFilterWidget(
                      categories: state.categories,
                      selectedCategory: state.selectedCategory,
                      onCategorySelected: (category) {
                        context
                            .read<ProductsBloc>()
                            .add(FilterByCategory(category));
                      },
                      isLoading: state.categories.isEmpty,
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 16)),

                  // Show loading indicator when filtering
                  if (state.isFiltering)
                    const SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: AppLoader(),
                        ),
                      ),
                    )
                  else

                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.62,
                      ),
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final product = state.products[index];
                        return StaggeredAnimation(
                          index: index,
                          child: ProductCard(product: product),
                        );
                      }, childCount: state.products.length),
                    ),
                  ),

                  if (!state.isFiltering)
                    const SliverToBoxAdapter(child: SizedBox(height: 12)),

                  if (!state.isFiltering)
                    SliverToBoxAdapter(
                      child: state.isLoadingMore
                          ? const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: AppLoader()),
                            )
                          : const SizedBox.shrink(),
                    ),

                  if (!state.isFiltering)
                    const SliverToBoxAdapter(child: SizedBox(height: 16)),

                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
