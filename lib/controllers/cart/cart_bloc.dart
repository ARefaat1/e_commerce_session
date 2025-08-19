import 'package:bloc/bloc.dart';
import '../../models/product.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<Product> _cartItems = [];

  CartBloc() : super(const CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddItem>(_onAddItem);
    on<RemoveItem>(_onRemoveItem);
    on<ClearCart>(_onClearCart);
  }

  void _onLoadCart(LoadCart event, Emitter<CartState> emit) {
    emit(const CartLoading());
    try {
      emit(CartLoaded(List.from(_cartItems))); // emit a copy
    } catch (e) {
      emit(CartError("Failed to load cart"));
    }
  }

  void _onAddItem(AddItem event, Emitter<CartState> emit) {
    _cartItems.add(event.product);
    emit(CartLoaded(List.from(_cartItems)));
  }

  void _onRemoveItem(RemoveItem event, Emitter<CartState> emit) {
    _cartItems.remove(event.product);
    emit(CartLoaded(List.from(_cartItems)));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    _cartItems.clear();
    emit(const CartLoaded([]));
  }
}
