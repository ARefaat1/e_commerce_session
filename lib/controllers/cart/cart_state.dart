import '../../models/product.dart';

abstract class CartState {
  const CartState();
}

class CartInitial extends CartState {
  const CartInitial();
}

class CartLoading extends CartState {
  const CartLoading();
}

class CartLoaded extends CartState {
  final List<Product> cartItems;
  const CartLoaded(this.cartItems);
}

class CartError extends CartState {
  final String message;
  const CartError(this.message);
}
