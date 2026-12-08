import 'package:dishdash/core/errors/failures.dart';
import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import 'package:fpdart/fpdart.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_local_data_source.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderLocalDataSource localDataSource;

  OrderRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, OrderEntity>> submitOrder({
    required List<CartItem> items,
    required double totalAmount,
    required int estimatedDeliveryMinutes,
  }) async {
    try {
      final order = await localDataSource.submitOrder(
        items: items,
        totalAmount: totalAmount,
        estimatedDeliveryMinutes: estimatedDeliveryMinutes,
      );
      return Right(order);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
