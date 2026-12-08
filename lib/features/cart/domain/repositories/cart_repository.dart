import 'package:dishdash/core/errors/failures.dart';
import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/cart_item.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItem>>> getCartItems();
  Future<Either<Failure, List<CartItem>>> addToCart(FoodItem foodItem, {int quantity = 1});
  Future<Either<Failure, List<CartItem>>> updateQuantity(String cartItemId, int newQuantity);
  Future<Either<Failure, List<CartItem>>> removeFromCart(String cartItemId);
  Future<Either<Failure, void>> clearCart();
}
