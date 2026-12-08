import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import 'package:equatable/equatable.dart';

enum OrderStatus { confirmed, preparing, outForDelivery, delivered }

class OrderEntity extends Equatable {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final DateTime orderDate;
  final int estimatedDeliveryMinutes;
  final OrderStatus status;

  const OrderEntity({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    required this.estimatedDeliveryMinutes,
    this.status = OrderStatus.confirmed,
  });

  @override
  List<Object?> get props => [
        id,
        items,
        totalAmount,
        orderDate,
        estimatedDeliveryMinutes,
        status,
      ];
}
