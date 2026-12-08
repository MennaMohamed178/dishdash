import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/food_item.dart';
import '../repositories/food_menu_repository.dart';

class GetFoodItemsUseCase implements UseCase<List<FoodItem>, NoParams> {
  final FoodMenuRepository repository;

  GetFoodItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<FoodItem>>> call(NoParams params) async {
    return await repository.getFoodItems();
  }
}
