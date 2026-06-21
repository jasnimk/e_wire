import 'package:hive/hive.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/data/api/products_api_service.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';

class ProductsRepository {
  late final ProductsApiService _apiService;
  late final Box<Product> _productsBox;
  late final Box _categoriesBox;
  late final Box _categoryImagesBox;

  ProductsRepository() {
    _apiService = ProductsApiService(DioClient.instance);
    _productsBox = Hive.box<Product>('products');
    _categoriesBox = Hive.box('categories');
    _categoryImagesBox = Hive.box('category_images');
  }

  Future<ProductResponse> getAllProducts({int? limit, int? skip, bool forceRefresh = false}) async {
    // Check cache first if not forcing refresh
    if (!forceRefresh && _productsBox.isNotEmpty) {
      final cachedProducts = _productsBox.values.toList();
      return ProductResponse(
        products: cachedProducts,
        total: cachedProducts.length,
        skip: skip ?? 0,
        limit: limit ?? cachedProducts.length,
      );
    }

    // Fetch from API
    final response = await _apiService.getAllProducts(limit: limit, skip: skip);

    // Cache products
    await _productsBox.clear();
    for (var product in response.products) {
      await _productsBox.put(product.id, product);
    }

    return response;
  }

  Future<Product> getProduct(int id) async {
    // Check cache first
    final cachedProduct = _productsBox.get(id);
    if (cachedProduct != null) {
      return cachedProduct;
    }

    // Fetch from API
    final product = await _apiService.getProduct(id);
    await _productsBox.put(id, product);
    return product;
  }

  Future<ProductResponse> searchProducts(String query) {
    return _apiService.searchProducts(query);
  }

  Future<ProductResponse> getProductsByCategory(String category) {
    return _apiService.getProductsByCategory(category);
  }

  Future<List<Category>> getCategories({bool forceRefresh = false}) async {
    // Check cache first if not forcing refresh
    if (!forceRefresh && _categoriesBox.isNotEmpty) {
      final cachedCategories = _categoriesBox.values
          .map((e) => Category.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      return cachedCategories;
    }

    // Fetch from API
    final categories = await _apiService.getCategories();

    // Cache categories
    await _categoriesBox.clear();
    for (var i = 0; i < categories.length; i++) {
      await _categoriesBox.put(i, categories[i].toJson());
    }

    return categories;
  }

  // Cache category images
  Future<void> cacheCategoryImages(Map<String, String> categoryImages) async {
    await _categoryImagesBox.clear();
    await _categoryImagesBox.putAll(categoryImages);
  }

  // Get cached category images
  Future<Map<String, String>> getCategoryImages() async {
    final Map<String, String> categoryImages = {};
    for (var key in _categoryImagesBox.keys) {
      categoryImages[key.toString()] = _categoryImagesBox.get(key).toString();
    }
    return categoryImages;
  }

  // Method to clear all cache
  Future<void> clearCache() async {
    await _productsBox.clear();
    await _categoriesBox.clear();
    await _categoryImagesBox.clear();
  }
}
