import 'package:flutter/foundation.dart'; // Import kIsWeb constant
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/food_item.dart';

class IsarService {
  late Future<Isar> db;

  IsarService() {
    db = openDB();
  }

  Future<Isar> openDB() async {
    if (Isar.instanceNames.isEmpty) {
      if (kIsWeb) {
        return await Isar.open(
          [FoodItemSchema],
        );
      } else {
        final dir = await getApplicationDocumentsDirectory();
        return await Isar.open(
          [FoodItemSchema],
          directory: dir.path,
        );
      }
    }
    return Isar.getInstance()!;
  }

  Future<void> saveFoodItem(FoodItem item) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.foodItems.put(item);
    });
  }

  Future<List<FoodItem>> getAllItems() async {
    final isar = await db;
    return await isar.foodItems.where().findAll();
  }

  // FIXED: Changed parameter type from 'int' to 'Id' to completely match your model's schema ID definition
  Future<void> deleteFoodItem(Id id) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.foodItems.delete(id);
    });
  }
}