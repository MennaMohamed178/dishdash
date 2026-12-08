class FirebaseConstants {
  FirebaseConstants._();

  // Firestore Collections
  static const String collectionFoodItems = 'food_items';
  static const String collectionCarts = 'carts';
  static const String collectionOrders = 'orders';

  // Temporary guest user (until Firebase Auth is integrated)
  static const String guestUserId = 'guest_user';

  // Field names — Food Item
  static const String fieldId = 'id';
  static const String fieldName = 'name';
  static const String fieldDescription = 'description';
  static const String fieldPrice = 'price';
  static const String fieldImageUrl = 'imageUrl';
  static const String fieldCategory = 'category';
  static const String fieldRating = 'rating';
  static const String fieldDeliveryTimeMinutes = 'deliveryTimeMinutes';
  static const String fieldIsPopular = 'isPopular';

  // Field names — Cart / Order
  static const String fieldUserId = 'userId';
  static const String fieldItems = 'items';
  static const String fieldUpdatedAt = 'updatedAt';
  static const String fieldTotalAmount = 'totalAmount';
  static const String fieldOrderDate = 'orderDate';
  static const String fieldEstimatedDeliveryMinutes = 'estimatedDeliveryMinutes';
  static const String fieldStatus = 'status';
}