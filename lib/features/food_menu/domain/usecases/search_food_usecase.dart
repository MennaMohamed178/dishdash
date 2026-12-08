import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/food_item.dart';
import '../repositories/food_menu_repository.dart';

class SearchFoodParams extends Equatable {
  final String query;

  const SearchFoodParams({required this.query});

  @override
  List<Object?> get props => [query];
}

class SearchFoodUseCase implements UseCase<List<FoodItem>, SearchFoodParams> {
  final FoodMenuRepository repository;

  SearchFoodUseCase(this.repository);

  @override
  Future<Either<Failure, List<FoodItem>>> call(SearchFoodParams params) async {
    return await repository.searchFoodItems(params.query);
  }
}
