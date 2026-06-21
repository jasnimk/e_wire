import 'package:equatable/equatable.dart';

abstract class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

class LoadProducts extends ProductsEvent {
  const LoadProducts();
}

class LoadMoreProducts extends ProductsEvent {
  const LoadMoreProducts();
}

class SearchProducts extends ProductsEvent {
  final String query;

  const SearchProducts(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterByCategory extends ProductsEvent {
  final String? category;

  const FilterByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class LoadCategories extends ProductsEvent {
  const LoadCategories();
}

class ClearFilters extends ProductsEvent {
  const ClearFilters();
}

class RefreshProducts extends ProductsEvent {
  const RefreshProducts();
}
