import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/firebase/firebase_constants.dart';
import '../models/food_item_model.dart';

abstract class FoodMenuRemoteDataSource {
  Future<List<FoodItemModel>> getFoodItems();
  Future<List<String>> getCategories();
  Future<List<FoodItemModel>> searchFood(String query);
}

class FoodMenuFirestoreDataSourceImpl implements FoodMenuRemoteDataSource {
  final FirebaseFirestore firestore;

  FoodMenuFirestoreDataSourceImpl({required this.firestore});

  @override
  Future<List<FoodItemModel>> getFoodItems() async {
    try {
      final snapshot = await firestore
          .collection(FirebaseConstants.collectionFoodItems)
          .get();

      final items = snapshot.docs.map((doc) {
        final data = doc.data();
        data[FirebaseConstants.fieldId] =
            (data[FirebaseConstants.fieldId] as String?) ?? doc.id;
        return FoodItemModel.fromJson(data);
      }).toList();

      return items;
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Firestore error: ${e.code}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<String>> getCategories() async {
    final items = await getFoodItems();
    final categories = <String>{'All'};
    for (final item in items) {
      categories.add(item.category);
    }
    return categories.toList();
  }

  @override
  Future<List<FoodItemModel>> searchFood(String query) async {
    final items = await getFoodItems();
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) return items;

    return items.where((item) {
      return item.name.toLowerCase().contains(cleanQuery) ||
          item.description.toLowerCase().contains(cleanQuery) ||
          item.category.toLowerCase().contains(cleanQuery);
    }).toList();
  }
}