import 'package:dishdash/features/cart/data/models/cart_item_model.dart';
import '../../domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.items,
    required super.totalAmount,
    required super.orderDate,
    required super.estimatedDeliveryMinutes,
    super.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      items: (json['items'] as List<dynamic>)
          .map((item) => CartItemModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      orderDate: DateTime.parse(json['orderDate'] as String),
      estimatedDeliveryMinutes: json['estimatedDeliveryMinutes'] as int,
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.confirmed,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => CartItemModel.fromEntity(item).toJson()).toList(),
      'totalAmount': totalAmount,
      'orderDate': orderDate.toIso8601String(),
      'estimatedDeliveryMinutes': estimatedDeliveryMinutes,
      'status': status.name,
    };
  }

  factory OrderModel.fromEntity(OrderEntity entity) {
    return OrderModel(
      id: entity.id,
      items: entity.items,
      totalAmount: entity.totalAmount,
      orderDate: entity.orderDate,
      estimatedDeliveryMinutes: entity.estimatedDeliveryMinutes,
      status: entity.status,
    );
  }
}
