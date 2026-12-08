import 'package:equatable/equatable.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {}

class OrderSubmitting extends OrderState {}

class OrderSuccess extends OrderState {
  final OrderEntity order;

  const OrderSuccess(this.order);

  @override
  List<Object?> get props => [order];
}

class OrderFailureState extends OrderState {
  final String message;

  const OrderFailureState(this.message);

  @override
  List<Object?> get props => [message];
}
