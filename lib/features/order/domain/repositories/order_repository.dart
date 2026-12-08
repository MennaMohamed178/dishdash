import 'package:dishdash/core/errors/failures.dart';
import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/order_entity.dart';

abstract class OrderRepository {
  Future<Either<Failure, OrderEntity>> submitOrder({
    required List<CartItem> items,
    required double totalAmount,
    required int estimatedDeliveryMinutes,
  });
}
