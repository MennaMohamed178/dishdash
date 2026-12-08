import 'package:dishdash/core/errors/failures.dart';
import 'package:dishdash/core/usecase/usecase.dart';
import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class AddToCartParams extends Equatable {
  final FoodItem foodItem;
  final int quantity;

  const AddToCartParams({required this.foodItem, this.quantity = 1});

  @override
  List<Object?> get props => [foodItem, quantity];
}

class AddToCartUseCase implements UseCase<List<CartItem>, AddToCartParams> {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  @override
  Future<Either<Failure, List<CartItem>>> call(AddToCartParams params) async {
    return await repository.addToCart(params.foodItem, quantity: params.quantity);
  }
}
