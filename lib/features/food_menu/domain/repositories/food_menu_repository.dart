import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/food_item.dart';

abstract class FoodMenuRepository {
  Future<Either<Failure, List<FoodItem>>> getFoodItems();
  Future<Either<Failure, List<String>>> getCategories();
  Future<Either<Failure, List<FoodItem>>> searchFoodItems(String query);
}
