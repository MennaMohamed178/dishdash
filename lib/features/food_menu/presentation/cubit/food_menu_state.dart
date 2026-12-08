import 'package:equatable/equatable.dart';
import '../../domain/entities/food_item.dart';

abstract class FoodMenuState extends Equatable {
  const FoodMenuState();

  @override
  List<Object?> get props => [];
}

class FoodMenuInitial extends FoodMenuState {}

class FoodMenuLoading extends FoodMenuState {}

class FoodMenuLoaded extends FoodMenuState {
  final List<FoodItem> allItems;
  final List<FoodItem> displayedItems;
  final List<String> categories;
  final String selectedCategory;
  final String searchQuery;

  const FoodMenuLoaded({
    required this.allItems,
    required this.displayedItems,
    required this.categories,
    required this.selectedCategory,
    this.searchQuery = '',
  });

  FoodMenuLoaded copyWith({
    List<FoodItem>? allItems,
    List<FoodItem>? displayedItems,
    List<String>? categories,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return FoodMenuLoaded(
      allItems: allItems ?? this.allItems,
      displayedItems: displayedItems ?? this.displayedItems,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        allItems,
        displayedItems,
        categories,
        selectedCategory,
        searchQuery,
      ];
}

class FoodMenuError extends FoodMenuState {
  final String message;

  const FoodMenuError(this.message);

  @override
  List<Object?> get props => [message];
}
