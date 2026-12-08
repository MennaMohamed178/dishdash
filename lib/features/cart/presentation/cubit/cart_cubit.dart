import 'package:dishdash/core/usecase/usecase.dart';
import 'package:dishdash/features/food_menu/domain/entities/food_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/add_to_cart_usecase.dart';
import '../../domain/usecases/clear_cart_usecase.dart';
import '../../domain/usecases/get_cart_usecase.dart';
import '../../domain/usecases/remove_from_cart_usecase.dart';
import '../../domain/usecases/update_cart_quantity_usecase.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartUseCase getCartUseCase;
  final AddToCartUseCase addToCartUseCase;
  final UpdateCartQuantityUseCase updateCartQuantityUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final ClearCartUseCase clearCartUseCase;

  CartCubit({
    required this.getCartUseCase,
    required this.addToCartUseCase,
    required this.updateCartQuantityUseCase,
    required this.removeFromCartUseCase,
    required this.clearCartUseCase,
  }) : super(CartInitial());

  Future<void> loadCart() async {
    emit(CartLoading());
    final result = await getCartUseCase(const NoParams());
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (items) => emit(CartLoaded(items: items)),
    );
  }

  Future<void> addToCart(FoodItem foodItem, {int quantity = 1}) async {
    final result = await addToCartUseCase(AddToCartParams(
      foodItem: foodItem,
      quantity: quantity,
    ));

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (items) => emit(CartLoaded(items: items)),
    );
  }

  Future<void> updateQuantity(String cartItemId, int newQuantity) async {
    final result = await updateCartQuantityUseCase(UpdateCartQuantityParams(
      cartItemId: cartItemId,
      newQuantity: newQuantity,
    ));

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (items) => emit(CartLoaded(items: items)),
    );
  }

  Future<void> removeFromCart(String cartItemId) async {
    final result = await removeFromCartUseCase(RemoveFromCartParams(cartItemId: cartItemId));

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (items) => emit(CartLoaded(items: items)),
    );
  }

  Future<void> clearCart() async {
    final result = await clearCartUseCase(const NoParams());

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (_) => emit(const CartLoaded(items: [])),
    );
  }
}
