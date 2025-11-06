import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final int price;
  int quantity;

  CartItem({required this.name, required this.price, this.quantity = 1});
}

class CartModel extends ChangeNotifier {
  // Lista de items en el carrito con toda su información
  final List<CartItem> _cartItems = [];

  // Getter para la lista de items
  List<CartItem> get cartItems => _cartItems;

  // Getter para el número total de items (considerando cantidades)
  int get itemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  // Getter para el total del precio
  int get totalPrice =>
      _cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

  // Agregar item al carrito
  void addToCart(String productName, String priceString) {
    int price = int.parse(priceString);

    // Verificar si el producto ya existe en el carrito
    int existingIndex = _cartItems.indexWhere(
      (item) => item.name == productName,
    );

    if (existingIndex != -1) {
      // Si existe, incrementar la cantidad
      _cartItems[existingIndex].quantity++;
    } else {
      // Si no existe, agregar nuevo item
      _cartItems.add(CartItem(name: productName, price: price));
    }

    notifyListeners();
  }

  // Incrementar cantidad de un item
  void incrementQuantity(int index) {
    if (index >= 0 && index < _cartItems.length) {
      _cartItems[index].quantity++;
      notifyListeners();
    }
  }

  // Decrementar cantidad de un item
  void decrementQuantity(int index) {
    if (index >= 0 && index < _cartItems.length) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        // Si la cantidad es 1, eliminar el item
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  // Eliminar item del carrito
  void removeFromCart(int index) {
    if (index >= 0 && index < _cartItems.length) {
      _cartItems.removeAt(index);
      notifyListeners();
    }
  }

  // Limpiar carrito
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
