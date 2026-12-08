import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_item.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final double deliveryFee;
  final double taxRate;

  const CartLoaded({
    required this.items,
    this.deliveryFee = 2.50,
    this.taxRate = 0.08,
  });

  bool get isEmpty => items.isEmpty;

  int get totalItemCount {
    return items.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return items.fold<double>(0.0, (sum, item) => sum + item.totalPrice);
  }

  double get tax => subtotal * taxRate;

  double get grandTotal {
    if (isEmpty) return 0.0;
    return subtotal + deliveryFee + tax;
  }

  int get estimatedDeliveryMinutes {
    if (isEmpty) return 25;
    int maxMins = 20;
    for (final item in items) {
      if (item.foodItem.deliveryTimeMinutes > maxMins) {
        maxMins = item.foodItem.deliveryTimeMinutes;
      }
    }
    return maxMins;
  }

  @override
  List<Object?> get props => [items, deliveryFee, taxRate];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}
