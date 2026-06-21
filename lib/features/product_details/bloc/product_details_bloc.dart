import 'package:flutter_bloc/flutter_bloc.dart';
import '../../products/repository/products_repository.dart';
import 'product_details_event.dart';
import 'product_details_state.dart';

class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  final ProductsRepository _repository;

  ProductDetailsBloc({required ProductsRepository repository})
      : _repository = repository,
        super(const ProductDetailsInitial()) {
    on<LoadProductDetails>(_onLoadProductDetails);
  }

  Future<void> _onLoadProductDetails(
    LoadProductDetails event,
    Emitter<ProductDetailsState> emit,
  ) async {
    try {
      emit(const ProductDetailsLoading());
      final product = await _repository.getProduct(event.productId);
      emit(ProductDetailsLoaded(product));
    } catch (e) {
      emit(ProductDetailsError(e.toString()));
    }
  }
}
