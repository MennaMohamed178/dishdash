import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class RemoveFromCartParams extends Equatable {
  final String cartItemId;

  const RemoveFromCartParams({required this.cartItemId});

  @override
  List<Object?> get props => [cartItemId];
}

class RemoveFromCartUseCase implements UseCase<List<CartItem>, RemoveFromCartParams> {
  final CartRepository repository;

  RemoveFromCartUseCase(this.repository);

  @override
  Future<Either<Failure, List<CartItem>>> call(RemoveFromCartParams params) async {
    return await repository.removeFromCart(params.cartItemId);
  }
}
