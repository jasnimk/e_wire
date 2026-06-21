import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/products_repository.dart';
import 'products_event.dart';
import 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductsRepository _repository;

  int _skip = 0;
  final int _limit = 20;
  bool _hasMore = true;

  ProductsBloc({required ProductsRepository repository})
      : _repository = repository,
        super(const ProductsInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<LoadMoreProducts>(_onLoadMoreProducts);
    on<SearchProducts>(_onSearchProducts);
    on<FilterByCategory>(_onFilterByCategory);
    on<LoadCategories>(_onLoadCategories);
    on<ClearFilters>(_onClearFilters);
    on<RefreshProducts>(_onRefreshProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductsState> emit,
  ) async {
    try {
      emit(const ProductsLoading());
      _skip = 0;
      _hasMore = true;

      final response = await _repository.getAllProducts(
        limit: _limit,
        skip: _skip,
        forceRefresh: false,
      );

      final categories = await _repository.getCategories(forceRefresh: false);
      final categoryNames = categories.map((c) => c.slug).toList();

      // Load category images from cache
      var categoryImages = await _repository.getCategoryImages();

      // If no cached category images, fetch them
      if (categoryImages.isEmpty) {
        for (final categorySlug in categoryNames) {
          try {
            final categoryResponse = await _repository.getProductsByCategory(categorySlug);
            if (categoryResponse.products.isNotEmpty) {
              categoryImages[categorySlug] = categoryResponse.products.first.thumbnail;
            }
          } catch (_) {
            // Skip this category if fetch fails
          }
        }
        // Cache the fetched images
        if (categoryImages.isNotEmpty) {
          await _repository.cacheCategoryImages(categoryImages);
        }
      }

      _hasMore = response.products.length < response.total;

      emit(ProductsLoaded(
        products: response.products,
        categories: categoryNames,
        categoryImages: categoryImages,
        hasMore: _hasMore,
      ));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> _onLoadMoreProducts(
    LoadMoreProducts event,
    Emitter<ProductsState> emit,
  ) async {
    if (!_hasMore) return;
    if (state is! ProductsLoaded) return;

    final currentState = state as ProductsLoaded;
    if (currentState.isLoadingMore) return;

    try {
      emit(currentState.copyWith(isLoadingMore: true));
      _skip += _limit;

      final response = await _repository.getAllProducts(
        limit: _limit,
        skip: _skip,
      );

      if (response.products.isEmpty) {
        _hasMore = false;
        emit(currentState.copyWith(
          isLoadingMore: false,
          hasMore: false,
        ));
        return;
      }

      final updatedProducts = [
        ...currentState.products,
        ...response.products,
      ];

      _hasMore = updatedProducts.length < response.total;

      emit(currentState.copyWith(
        products: updatedProducts,
        isLoadingMore: false,
        hasMore: _hasMore,
      ));
    } catch (e) {
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  Future<void> _onSearchProducts(
    SearchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(const LoadProducts());
      return;
    }

    try {
      _skip = 0;
      _hasMore = false;

      final currentState = state is ProductsLoaded ? state as ProductsLoaded : null;

      final response = await _repository.searchProducts(event.query);

      emit(ProductsLoaded(
        products: response.products,
        categories: currentState?.categories ?? [],
        categoryImages: currentState?.categoryImages ?? {},
        searchQuery: event.query,
        hasMore: false,
      ));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> _onFilterByCategory(
    FilterByCategory event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.category == null || event.category!.isEmpty) {
      add(const LoadProducts());
      return;
    }

    try {
      _skip = 0;
      _hasMore = false;

      final currentState = state is ProductsLoaded ? state as ProductsLoaded : null;

      // Emit filtering state
      if (currentState != null) {
        emit(currentState.copyWith(isFiltering: true));
      }

      final response = await _repository.getProductsByCategory(event.category!);

      emit(ProductsLoaded(
        products: response.products,
        categories: currentState?.categories ?? [],
        categoryImages: currentState?.categoryImages ?? {},
        selectedCategory: event.category,
        isFiltering: false,
        hasMore: false,
      ));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<ProductsState> emit,
  ) async {
    try {
      final categories = await _repository.getCategories();
      final categoryNames = categories.map((c) => c.slug).toList();

      if (state is ProductsLoaded) {
        emit((state as ProductsLoaded).copyWith(categories: categoryNames));
      }
    } catch (_) {
      // Silently fail for categories
    }
  }

  Future<void> _onClearFilters(
    ClearFilters event,
    Emitter<ProductsState> emit,
  ) async {
    add(const LoadProducts());
  }

  Future<void> _onRefreshProducts(
    RefreshProducts event,
    Emitter<ProductsState> emit,
  ) async {
    try {
      emit(const ProductsLoading());
      _skip = 0;
      _hasMore = true;

      final response = await _repository.getAllProducts(
        limit: _limit,
        skip: _skip,
        forceRefresh: true,
      );

      final categories = await _repository.getCategories(forceRefresh: true);
      final categoryNames = categories.map((c) => c.slug).toList();

      // Build category images map - fetch first product from each category
      final categoryImages = <String, String>{};
      for (final categorySlug in categoryNames) {
        try {
          final categoryResponse = await _repository.getProductsByCategory(categorySlug);
          if (categoryResponse.products.isNotEmpty) {
            categoryImages[categorySlug] = categoryResponse.products.first.thumbnail;
          }
        } catch (_) {
          // Skip this category if fetch fails
        }
      }

      // Cache category images
      await _repository.cacheCategoryImages(categoryImages);

      _hasMore = response.products.length < response.total;

      emit(ProductsLoaded(
        products: response.products,
        categories: categoryNames,
        categoryImages: categoryImages,
        hasMore: _hasMore,
      ));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}
