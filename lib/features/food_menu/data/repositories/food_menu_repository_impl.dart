import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/food_item.dart';
import '../../domain/repositories/food_menu_repository.dart';
import '../datasources/food_menu_remote_data_source.dart';

class FoodMenuRepositoryImpl implements FoodMenuRepository {
  final FoodMenuRemoteDataSource remoteDataSource;

  FoodMenuRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<FoodItem>>> getFoodItems() async {
    try {
      final items = await remoteDataSource.getFoodItems();
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      return Right(categories);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FoodItem>>> searchFoodItems(String query) async {
    try {
      final results = await remoteDataSource.searchFood(query);
      return Right(results);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}