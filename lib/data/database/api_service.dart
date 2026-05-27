import 'package:dio/dio.dart';
import '../models/recipe.dart';

class ApiService {
  final Dio _dio = Dio();
  
  // Replace this placeholder with your real Spoonacular API key
  final String _apiKey = 'YOUR_SPOONACULAR_API_KEY_HERE';
  final String _baseUrl = 'https://api.spoonacular.com/recipes/findByIngredients';

  Future<List<Recipe>> fetchRecipesByIngredients(List<String> ingredients) async {
    if (ingredients.isEmpty) return [];

    try {
      // Spoonacular expects ingredients joined together by commas: "milk,eggs,cheese"
      final ingredientsQuery = ingredients.join(',');

      final response = await _dio.get(
        _baseUrl,
        queryParameters: {
          'ingredients': ingredientsQuery,
          'number': 5, // Limit result list to top 5 recommendations
          'ranking': 1, // Maximize used ingredients first
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Recipe.fromJson(json)).toList();
      } else {
        throw Exception('Failed to connect to API server');
      }
    } catch (e) {
      throw Exception('Network error while looking up recipes: $e');
    }
  }
}