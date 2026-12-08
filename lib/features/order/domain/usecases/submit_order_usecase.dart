import 'package:dishdash/core/errors/failures.dart';
import 'package:dishdash/core/usecase/usecase.dart';
import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/order_entity.dart';
import '../repositories/order_repository.dart';

class SubmitOrderParams extends Equatable {
  final List<CartItem> items;
  final double totalAmount;
  final int estimatedDeliveryMinutes;

  const SubmitOrderParams({
    required this.items,
    required this.totalAmount,
    required this.estimatedDeliveryMinutes,
  });

  @override
  List<Object?> get props => [items, totalAmount, estimatedDeliveryMinutes];
}

class SubmitOrderUseCase implements UseCase<OrderEntity, SubmitOrderParams> {
  final OrderRepository repository;

  SubmitOrderUseCase(this.repository);

  @override
  Future<Either<Failure, OrderEntity>> call(SubmitOrderParams params) async {
    return await repository.submitOrder(
      items: params.items,
      totalAmount: params.totalAmount,
      estimatedDeliveryMinutes: params.estimatedDeliveryMinutes,
    );
  }
}
