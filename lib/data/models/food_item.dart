import 'package:isar/isar.dart';

part 'food_item.g.dart';

@collection
class FoodItem {
  Id? id; 

  late String name;
  late String category;
  late DateTime purchaseDate;
  late DateTime expiryDate;

  int get daysRemaining {

    final today = DateTime.now();
    final cleanToday = DateTime(today.year, today.month, today.day);
    final cleanExpiry = DateTime(expiryDate.year, expiryDate.month, expiryDate.day);
    
    return cleanExpiry.difference(cleanToday).inDays;
  }
}