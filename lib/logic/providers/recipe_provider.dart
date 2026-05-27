import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/api_service.dart';
import '../../data/models/recipe.dart';
import 'fridge_provider.dart';

// 1. Expose our network API client globally
final apiServiceProvider = Provider((ref) => ApiService());

// 2. Asynchronous FutureProvider that dynamically updates whenever the fridge contents change
final recommendationProvider = FutureProvider<List<Recipe>>((ref) async {
  final apiClient = ref.watch(apiServiceProvider);
  
  final currentFridgeItems = ref.watch(fridgeProvider);
  
  final ingredientNames = currentFridgeItems.map((item) => item.name).toList();

  if (ingredientNames.isEmpty) {
    return [];
  }

  return await apiClient.fetchRecipesByIngredients(ingredientNames);
});