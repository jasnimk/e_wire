import 'package:equatable/equatable.dart';
import '../models/product_model.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

class ProductsLoaded extends ProductsState {
  final List<Product> products;
  final List<String> categories;
  final Map<String, String> categoryImages;
  final bool isLoadingMore;
  final bool isFiltering;
  final bool hasMore;
  final String? selectedCategory;
  final String searchQuery;

  const ProductsLoaded({
    required this.products,
    this.categories = const [],
    this.categoryImages = const {},
    this.isLoadingMore = false,
    this.isFiltering = false,
    this.hasMore = true,
    this.selectedCategory,
    this.searchQuery = '',
  });

  ProductsLoaded copyWith({
    List<Product>? products,
    List<String>? categories,
    Map<String, String>? categoryImages,
    bool? isLoadingMore,
    bool? isFiltering,
    bool? hasMore,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return ProductsLoaded(
      products: products ?? this.products,
      categories: categories ?? this.categories,
      categoryImages: categoryImages ?? this.categoryImages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isFiltering: isFiltering ?? this.isFiltering,
      hasMore: hasMore ?? this.hasMore,
      selectedCategory: selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        products,
        categories,
        categoryImages,
        isLoadingMore,
        isFiltering,
        hasMore,
        selectedCategory,
        searchQuery,
      ];
}

class ProductsError extends ProductsState {
  final String message;

  const ProductsError(this.message);

  @override
  List<Object?> get props => [message];
}
