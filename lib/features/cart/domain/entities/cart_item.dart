import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final String id;
  final FoodItem foodItem;
  final int quantity;

  const CartItem({
    required this.id,
    required this.foodItem,
    required this.quantity,
  });

  double get totalPrice => foodItem.price * quantity;

  CartItem copyWith({
    String? id,
    FoodItem? foodItem,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      foodItem: foodItem ?? this.foodItem,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [id, foodItem, quantity];
}
