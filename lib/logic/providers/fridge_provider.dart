import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/isar_service.dart';
import '../../data/models/food_item.dart';

// 1. Expose our Isar Service globally via Riverpod
final databaseProvider = Provider((ref) => IsarService());

// 2. Create a StateNotifier to handle our list of food items
class FridgeNotifier extends StateNotifier<List<FoodItem>> {
  final IsarService _db;

  FridgeNotifier(this._db) : super([]) {
    _loadItems(); // Automatically load inventory on startup
  }

  Future<void> _loadItems() async {
    state = await _db.getAllItems();
  }

  Future<void> addItem(String name, String category, DateTime expiry) async {
    final newItem = FoodItem()
      ..name = name
      ..category = category
      ..purchaseDate = DateTime.now()
      ..expiryDate = expiry;

    await _db.saveFoodItem(newItem);
    await _loadItems(); // Refresh our state list
  }

  Future<void> removeItem(int id) async {
    await _db.deleteFoodItem(id);
    await _loadItems(); // Refresh our state list
  }
}

// 3. Expose the FridgeNotifier to the presentation layer
final fridgeProvider = StateNotifierProvider<FridgeNotifier, List<FoodItem>>((ref) {
  final dbService = ref.watch(databaseProvider);
  return FridgeNotifier(dbService);
});