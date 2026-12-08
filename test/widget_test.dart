import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import 'package:dishdash/features/cart/presentation/cubit/cart_state.dart';
import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DishDash Clean Architecture Domain & Calculation Tests', () {
    const testFood1 = FoodItem(
      id: 'dish_1',
      name: 'Smash Burger',
      description: 'Juicy Angus patty',
      price: 10.00,
      imageUrl: '',
      category: 'Burgers',
      rating: 4.8,
      deliveryTimeMinutes: 20,
    );

    const testFood2 = FoodItem(
      id: 'dish_2',
      name: 'Truffle Pizza',
      description: 'Artisan wood fired',
      price: 15.00,
      imageUrl: '',
      category: 'Pizza',
      rating: 4.9,
      deliveryTimeMinutes: 25,
    );

    test('CartItem correctly calculates total price based on quantity', () {
      const cartItem = CartItem(id: 'c1', foodItem: testFood1, quantity: 3);
      expect(cartItem.totalPrice, 30.00);
    });

    test('CartLoaded state calculates subtotal, taxes, and grand total correctly', () {
      const item1 = CartItem(id: 'c1', foodItem: testFood1, quantity: 2); // 20.00
      const item2 = CartItem(id: 'c2', foodItem: testFood2, quantity: 1); // 15.00

      const cartState = CartLoaded(
        items: [item1, item2],
        deliveryFee: 2.50,
        taxRate: 0.10, // 10% for easy math
      );

      // Subtotal = 20.00 + 15.00 = 35.00
      expect(cartState.subtotal, 35.00);
      expect(cartState.totalItemCount, 3);
      expect(cartState.tax, 3.50);
      // Grand Total = 35.00 + 2.50 + 3.50 = 41.00
      expect(cartState.grandTotal, 41.00);
      // Estimated delivery time takes max of items (25 min)
      expect(cartState.estimatedDeliveryMinutes, 25);
    });
  });
}
