import '../models/food_item_model.dart';

abstract class FoodMenuLocalDataSource {
  Future<List<FoodItemModel>> getFoodItems();
  Future<List<String>> getCategories();
  Future<List<FoodItemModel>> searchFood(String query);
}

class FoodMenuLocalDataSourceImpl implements FoodMenuLocalDataSource {
  // Mock In-Memory Dataset representing our DishDash Menu
  final List<FoodItemModel> _menuItems = const [
    FoodItemModel(
      id: 'dish_1',
      name: 'Double Smokehouse Smash Burger',
      description: 'Two smashed Angus beef patties, aged cheddar, caramelized onion relish, and signature smoky DishDash sauce on a brioche bun.',
      price: 11.99,
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800&auto=format&fit=crop&q=80',
      category: 'Burgers',
      rating: 4.9,
      deliveryTimeMinutes: 20,
      isPopular: true,
    ),
    FoodItemModel(
      id: 'dish_2',
      name: 'Artisan Truffle Mushroom Pizza',
      description: 'Wood-fired crust topped with sautéed wild mushrooms, white truffle oil, fior di latte mozzarella, and fresh thyme.',
      price: 15.49,
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800&auto=format&fit=crop&q=80',
      category: 'Pizza',
      rating: 4.8,
      deliveryTimeMinutes: 25,
      isPopular: true,
    ),
    FoodItemModel(
      id: 'dish_3',
      name: 'Creamy Garlic Parmesan Penne',
      description: 'Al dente penne pasta tossed in rich garlic parmesan cream with sun-dried tomatoes, spinach, and grilled chicken breast.',
      price: 13.99,
      imageUrl: 'https://images.unsplash.com/photo-1621996346565-e3d5d6281691?w=800&auto=format&fit=crop&q=80',
      category: 'Pasta',
      rating: 4.7,
      deliveryTimeMinutes: 22,
      isPopular: false,
    ),
    FoodItemModel(
      id: 'dish_4',
      name: 'Nashville Crispy Hot Tender Basket',
      description: 'Buttermilk fried chicken strips glazed with spicy cayenne chili oil, served with dill pickles and buttermilk ranch.',
      price: 12.50,
      imageUrl: 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=800&auto=format&fit=crop&q=80',
      category: 'Chicken',
      rating: 4.9,
      deliveryTimeMinutes: 18,
      isPopular: true,
    ),
    FoodItemModel(
      id: 'dish_5',
      name: 'Mediterranean Grilled Chicken Bowl',
      description: 'Herbed quinoa, crisp romaine, kalamata olives, cherry tomatoes, creamy feta cheese, and cucumber tzatziki vinaigrette.',
      price: 10.99,
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&auto=format&fit=crop&q=80',
      category: 'Salads',
      rating: 4.6,
      deliveryTimeMinutes: 15,
      isPopular: false,
    ),
    FoodItemModel(
      id: 'dish_6',
      name: 'Molten Belgian Chocolate Fudge Cake',
      description: 'Warm chocolate lava cake with molten center, dark chocolate ganache drizzle, and roasted almond flakes.',
      price: 7.99,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800&auto=format&fit=crop&q=80',
      category: 'Desserts',
      rating: 4.9,
      deliveryTimeMinutes: 15,
      isPopular: true,
    ),
    FoodItemModel(
      id: 'dish_7',
      name: 'Fresh Mango Passionfruit Refresher',
      description: 'Crushed ripe mango, wild passionfruit pulp, sparkling soda, and fresh mint leaves over crushed ice.',
      price: 5.49,
      imageUrl: 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=800&auto=format&fit=crop&q=80',
      category: 'Drinks',
      rating: 4.8,
      deliveryTimeMinutes: 10,
      isPopular: false,
    ),
  ];

  @override
  Future<List<FoodItemModel>> getFoodItems() async {
    // Simulate slight network/local latency
    await Future.delayed(const Duration(milliseconds: 300));
    return _menuItems;
  }

  @override
  Future<List<String>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 100));
    final categories = <String>{'All'};
    for (final item in _menuItems) {
      categories.add(item.category);
    }
    return categories.toList();
  }

  @override
  Future<List<FoodItemModel>> searchFood(String query) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) {
      return _menuItems;
    }

    final filtered = _menuItems.where((item) {
      return item.name.toLowerCase().contains(cleanQuery) ||
          item.description.toLowerCase().contains(cleanQuery) ||
          item.category.toLowerCase().contains(cleanQuery);
    }).toList();

    return filtered;
  }
}
