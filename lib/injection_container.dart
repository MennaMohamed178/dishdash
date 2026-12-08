import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';

// Food Menu Feature (Firestore)
import 'features/food_menu/data/datasources/food_menu_remote_data_source.dart';
import 'features/food_menu/data/repositories/food_menu_repository_impl.dart';
import 'features/food_menu/domain/repositories/food_menu_repository.dart';
import 'features/food_menu/domain/usecases/get_food_items_usecase.dart';
import 'features/food_menu/domain/usecases/search_food_usecase.dart';
import 'features/food_menu/presentation/cubit/food_menu_cubit.dart';

// Cart Feature (still Local — temporary)
import 'features/cart/data/datasources/cart_local_data_source.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/domain/repositories/cart_repository.dart';
import 'features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'features/cart/domain/usecases/clear_cart_usecase.dart';
import 'features/cart/domain/usecases/get_cart_usecase.dart';
import 'features/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'features/cart/domain/usecases/update_cart_quantity_usecase.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';

// Order Feature (still Local — temporary)
import 'features/order/data/datasources/order_local_data_source.dart';
import 'features/order/data/repositories/order_repository_impl.dart';
import 'features/order/domain/repositories/order_repository.dart';
import 'features/order/domain/usecases/submit_order_usecase.dart';
import 'features/order/presentation/cubit/order_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  //! =================================================================
  //! Core / External
  //! =================================================================
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  //! =================================================================
  //! Feature: Food Menu  →  Firestore
  //! =================================================================
  sl.registerFactory(
    () => FoodMenuCubit(
      getFoodItemsUseCase: sl(),
      searchFoodUseCase: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetFoodItemsUseCase(sl()));
  sl.registerLazySingleton(() => SearchFoodUseCase(sl()));

  sl.registerLazySingleton<FoodMenuRepository>(
    () => FoodMenuRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<FoodMenuRemoteDataSource>(
    () => FoodMenuFirestoreDataSourceImpl(firestore: sl()),
  );

  //! =================================================================
  //! Feature: Cart  →  still Local (temporary until Phase 2)
  //! =================================================================
  sl.registerLazySingleton(
    () => CartCubit(
      getCartUseCase: sl(),
      addToCartUseCase: sl(),
      updateCartQuantityUseCase: sl(),
      removeFromCartUseCase: sl(),
      clearCartUseCase: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetCartUseCase(sl()));
  sl.registerLazySingleton(() => AddToCartUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCartQuantityUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFromCartUseCase(sl()));
  sl.registerLazySingleton(() => ClearCartUseCase(sl()));

  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDataSource: sl()),
  );

  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImpl(),
  );

  //! =================================================================
  //! Feature: Order  →  still Local (temporary until Phase 3)
  //! =================================================================
  sl.registerFactory(
    () => OrderCubit(submitOrderUseCase: sl()),
  );

  sl.registerLazySingleton(() => SubmitOrderUseCase(sl()));

  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(localDataSource: sl()),
  );

  sl.registerLazySingleton<OrderLocalDataSource>(
    () => OrderLocalDataSourceImpl(),
  );
}