import 'package:dishdash/core/errors/failures.dart';
import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import 'package:fpdart/fpdart.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      final items = await localDataSource.getCartItems();
      return Right(items);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> addToCart(FoodItem foodItem, {int quantity = 1}) async {
    try {
      final items = await localDataSource.addToCart(foodItem, quantity: quantity);
      return Right(items);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> updateQuantity(String cartItemId, int newQuantity) async {
    try {
      final items = await localDataSource.updateQuantity(cartItemId, newQuantity);
      return Right(items);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> removeFromCart(String cartItemId) async {
    try {
      final items = await localDataSource.removeFromCart(cartItemId);
      return Right(items);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDataSource.clearCart();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
