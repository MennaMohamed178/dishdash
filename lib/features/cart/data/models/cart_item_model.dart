import 'package:dishdash/features/food_menu/data/models/food_item_model.dart';
import '../../domain/entities/cart_item.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    required super.id,
    required super.foodItem,
    required super.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] as String,
      foodItem: FoodItemModel.fromJson(json['foodItem'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'foodItem': FoodItemModel.fromEntity(foodItem).toJson(),
      'quantity': quantity,
    };
  }

  factory CartItemModel.fromEntity(CartItem entity) {
    return CartItemModel(
      id: entity.id,
      foodItem: entity.foodItem,
      quantity: entity.quantity,
    );
  }
}
