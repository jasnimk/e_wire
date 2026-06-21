import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/cart_repository.dart';
import '../models/cart_item.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository _repository;

  CartBloc({required CartRepository repository})
      : _repository = repository,
        super(const CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
    on<ClearCart>(_onClearCart);
  }

  Future<void> _onLoadCart(
    LoadCart event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartLoading());
    final cartItems = await _repository.loadCart();
    emit(CartLoaded(cartItems));
  }

  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<CartState> emit,
  ) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final updatedItems = Map<int, CartItem>.from(currentState.items);

    if (updatedItems.containsKey(event.product.id)) {
      final existingItem = updatedItems[event.product.id]!;
      updatedItems[event.product.id] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
    } else {
      updatedItems[event.product.id] = CartItem(product: event.product);
    }

    await _repository.saveCart(updatedItems);
    emit(CartLoaded(updatedItems));
  }

  Future<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final updatedItems = Map<int, CartItem>.from(currentState.items);
    updatedItems.remove(event.productId);

    await _repository.saveCart(updatedItems);
    emit(CartLoaded(updatedItems));
  }

  Future<void> _onUpdateQuantity(
    UpdateQuantity event,
    Emitter<CartState> emit,
  ) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;

    if (event.quantity <= 0) {
      add(RemoveFromCart(event.productId));
      return;
    }

    if (!currentState.items.containsKey(event.productId)) return;

    final updatedItems = Map<int, CartItem>.from(currentState.items);
    final item = updatedItems[event.productId]!;
    updatedItems[event.productId] = item.copyWith(quantity: event.quantity);

    await _repository.saveCart(updatedItems);
    emit(CartLoaded(updatedItems));
  }

  Future<void> _onIncrementQuantity(
    IncrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    if (!currentState.items.containsKey(event.productId)) return;

    final updatedItems = Map<int, CartItem>.from(currentState.items);
    final item = updatedItems[event.productId]!;
    updatedItems[event.productId] = item.copyWith(
      quantity: item.quantity + 1,
    );

    await _repository.saveCart(updatedItems);
    emit(CartLoaded(updatedItems));
  }

  Future<void> _onDecrementQuantity(
    DecrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    if (!currentState.items.containsKey(event.productId)) return;

    final item = currentState.items[event.productId]!;

    if (item.quantity > 1) {
      final updatedItems = Map<int, CartItem>.from(currentState.items);
      updatedItems[event.productId] = item.copyWith(
        quantity: item.quantity - 1,
      );
      await _repository.saveCart(updatedItems);
      emit(CartLoaded(updatedItems));
    } else {
      add(RemoveFromCart(event.productId));
    }
  }

  Future<void> _onClearCart(
    ClearCart event,
    Emitter<CartState> emit,
  ) async {
    await _repository.clearCart();
    emit(const CartLoaded({}));
  }
}
