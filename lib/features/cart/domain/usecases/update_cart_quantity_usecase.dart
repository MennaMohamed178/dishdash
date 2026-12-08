import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class UpdateCartQuantityParams extends Equatable {
  final String cartItemId;
  final int newQuantity;

  const UpdateCartQuantityParams({
    required this.cartItemId,
    required this.newQuantity,
  });

  @override
  List<Object?> get props => [cartItemId, newQuantity];
}

class UpdateCartQuantityUseCase implements UseCase<List<CartItem>, UpdateCartQuantityParams> {
  final CartRepository repository;

  UpdateCartQuantityUseCase(this.repository);

  @override
  Future<Either<Failure, List<CartItem>>> call(UpdateCartQuantityParams params) async {
    return await repository.updateQuantity(params.cartItemId, params.newQuantity);
  }
}
