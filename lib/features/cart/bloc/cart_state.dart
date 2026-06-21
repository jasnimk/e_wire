import 'package:equatable/equatable.dart';
import '../models/cart_item.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {
  const CartInitial();
}

class CartLoading extends CartState {
  const CartLoading();
}

class CartLoaded extends CartState {
  final Map<int, CartItem> items;

  const CartLoaded(this.items);

  List<CartItem> get cartItems => items.values.toList();

  int get itemCount =>
      items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  bool isInCart(int productId) => items.containsKey(productId);

  int getQuantity(int productId) => items[productId]?.quantity ?? 0;

  CartLoaded copyWith({Map<int, CartItem>? items}) {
    return CartLoaded(items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
