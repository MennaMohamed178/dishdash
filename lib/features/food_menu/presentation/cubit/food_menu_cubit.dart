import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/food_item.dart';
import '../../domain/usecases/get_food_items_usecase.dart';
import '../../domain/usecases/search_food_usecase.dart';
import 'food_menu_state.dart';

class FoodMenuCubit extends Cubit<FoodMenuState> {
  final GetFoodItemsUseCase getFoodItemsUseCase;
  final SearchFoodUseCase searchFoodUseCase;

  FoodMenuCubit({
    required this.getFoodItemsUseCase,
    required this.searchFoodUseCase,
  }) : super(FoodMenuInitial());

  Future<void> loadMenu() async {
    emit(FoodMenuLoading());
    final result = await getFoodItemsUseCase(const NoParams());

    result.fold(
      (failure) => emit(FoodMenuError(failure.message)),
      (items) {
        final categories = <String>{'All'};
        for (final item in items) {
          categories.add(item.category);
        }

        emit(FoodMenuLoaded(
          allItems: items,
          displayedItems: items,
          categories: categories.toList(),
          selectedCategory: 'All',
        ));
      },
    );
  }

  void selectCategory(String category) {
    if (state is FoodMenuLoaded) {
      final currentState = state as FoodMenuLoaded;
      final filtered = _filterItems(
        items: currentState.allItems,
        category: category,
        query: currentState.searchQuery,
      );

      emit(currentState.copyWith(
        selectedCategory: category,
        displayedItems: filtered,
      ));
    }
  }

  void searchFood(String query) {
    if (state is FoodMenuLoaded) {
      final currentState = state as FoodMenuLoaded;
      final filtered = _filterItems(
        items: currentState.allItems,
        category: currentState.selectedCategory,
        query: query,
      );

      emit(currentState.copyWith(
        searchQuery: query,
        displayedItems: filtered,
      ));
    }
  }

  List<FoodItem> _filterItems({
    required List<FoodItem> items,
    required String category,
    required String query,
  }) {
    return items.where((item) {
      final matchesCategory = category == 'All' || item.category == category;
      final matchesQuery = query.trim().isEmpty ||
          item.name.toLowerCase().contains(query.trim().toLowerCase()) ||
          item.description.toLowerCase().contains(query.trim().toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }
}
