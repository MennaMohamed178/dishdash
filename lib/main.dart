
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/food_menu/presentation/cubit/food_menu_cubit.dart';
import 'features/food_menu/presentation/screens/home_screen.dart';
import 'features/order/presentation/cubit/order_cubit.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await di.initDependencies();
  runApp(const DishDashApp());
}
class DishDashApp extends StatelessWidget {
  const DishDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<FoodMenuCubit>(
          create: (_) => di.sl<FoodMenuCubit>()..loadMenu(),
        ),
        BlocProvider<CartCubit>(
          create: (_) => di.sl<CartCubit>()..loadCart(),
        ),
        BlocProvider<OrderCubit>(
          create: (_) => di.sl<OrderCubit>(),
        ),
      ],
      child: MaterialApp(
        title: 'DishDash - Food Ordering App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
