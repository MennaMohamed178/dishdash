import 'package:dishdash/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/submit_order_usecase.dart';
import 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final SubmitOrderUseCase submitOrderUseCase;

  OrderCubit({required this.submitOrderUseCase}) : super(OrderInitial());

  Future<void> submitOrder({
    required List<CartItem> items,
    required double totalAmount,
    required int estimatedDeliveryMinutes,
  }) async {
    emit(OrderSubmitting());

    final result = await submitOrderUseCase(SubmitOrderParams(
      items: items,
      totalAmount: totalAmount,
      estimatedDeliveryMinutes: estimatedDeliveryMinutes,
    ));

    result.fold(
      (failure) => emit(OrderFailureState(failure.message)),
      (order) => emit(OrderSuccess(order)),
    );
  }
}
