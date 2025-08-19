import 'package:e_commerce_session/controllers/cart/cart_bloc.dart';
import 'package:e_commerce_session/controllers/cart/cart_event.dart';
import 'package:e_commerce_session/controllers/cart/cart_state.dart';
import 'package:e_commerce_session/models/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartBloc()..add(LoadCart()),
      child: Scaffold(
        appBar: AppBar(title: const Text("My Cart")),
        body: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CartLoaded) {
              if (state.cartItems.isEmpty) {
                return const Center(child: Text("Your cart is empty"));
              }
              return ListView.builder(
                itemCount: state.cartItems.length,
                itemBuilder: (context, index) {
                  final product = state.cartItems[index];
                  return ListTile(
                    title: Text(product.title),
                    subtitle: Text("\$${product.price}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle),
                      onPressed: () {
                        context.read<CartBloc>().add(RemoveItem(product));
                      },
                    ),
                  );
                },
              );
            } else if (state is CartError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            final product = Product(
              id: 99,
              title: "Test Product",
              price: 9.99,
              description: "Sample",
              category: "Test",
              image: "https://via.placeholder.com/150",
            );
            context.read<CartBloc>().add(AddItem(product));
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
