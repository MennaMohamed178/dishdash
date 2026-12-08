import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import '../models/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<List<CartItemModel>> addToCart(FoodItem foodItem, {int quantity = 1});
  Future<List<CartItemModel>> updateQuantity(String cartItemId, int newQuantity);
  Future<List<CartItemModel>> removeFromCart(String cartItemId);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final List<CartItemModel> _cartItems = [];

  @override
  Future<List<CartItemModel>> getCartItems() async {
    return List.unmodifiable(_cartItems);
  }

  @override
  Future<List<CartItemModel>> addToCart(FoodItem foodItem, {int quantity = 1}) async {
    final existingIndex = _cartItems.indexWhere((item) => item.foodItem.id == foodItem.id);

    if (existingIndex != -1) {
      final existing = _cartItems[existingIndex];
      _cartItems[existingIndex] = CartItemModel(
        id: existing.id,
        foodItem: existing.foodItem,
        quantity: existing.quantity + quantity,
      );
    } else {
      _cartItems.add(
        CartItemModel(
          id: 'cart_${DateTime.now().millisecondsSinceEpoch}_${foodItem.id}',
          foodItem: foodItem,
          quantity: quantity,
        ),
      );
    }

    return List.unmodifiable(_cartItems);
  }

  @override
  Future<List<CartItemModel>> updateQuantity(String cartItemId, int newQuantity) async {
    final index = _cartItems.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      if (newQuantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        final current = _cartItems[index];
        _cartItems[index] = CartItemModel(
          id: current.id,
          foodItem: current.foodItem,
          quantity: newQuantity,
        );
      }
    }
    return List.unmodifiable(_cartItems);
  }

  @override
  Future<List<CartItemModel>> removeFromCart(String cartItemId) async {
    _cartItems.removeWhere((item) => item.id == cartItemId);
    return List.unmodifiable(_cartItems);
  }

  @override
  Future<void> clearCart() async {
    _cartItems.clear();
  }
}
