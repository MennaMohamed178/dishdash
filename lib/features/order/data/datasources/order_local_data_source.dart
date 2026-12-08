import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import '../models/order_model.dart';

abstract class OrderLocalDataSource {
  Future<OrderModel> submitOrder({
    required List<CartItem> items,
    required double totalAmount,
    required int estimatedDeliveryMinutes,
  });
}

class OrderLocalDataSourceImpl implements OrderLocalDataSource {
  final List<OrderModel> _orders = [];

  @override
  Future<OrderModel> submitOrder({
    required List<CartItem> items,
    required double totalAmount,
    required int estimatedDeliveryMinutes,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final order = OrderModel(
      id: 'DD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      items: items,
      totalAmount: totalAmount,
      orderDate: DateTime.now(),
      estimatedDeliveryMinutes: estimatedDeliveryMinutes,
    );

    _orders.add(order);
    return order;
  }
}
