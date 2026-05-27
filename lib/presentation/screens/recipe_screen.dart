import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../logic/providers/recipe_provider.dart';

class RecipeScreen extends ConsumerWidget {
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Read the async execution status of our network endpoint
    final recipesAsyncValue = ref.watch(recommendationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Suggested Recipes 🍲'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: recipesAsyncValue.when(
        // 1. Loading State
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        // 2. Error State
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Make sure your API Key is added correctly!\n\nError details: $error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ),
        // 3. Success State
        data: (recipes) {
          if (recipes.isEmpty) {
            return const Center(
              child: Text('Add more items to your fridge to get recipe ideas!'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final recipe = recipes[index];
              return Card(
                key: ValueKey(recipe.id), // Fixed: Key moved to top-most container
                clipBehavior: Clip.antiAlias,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      recipe.imageUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox(
                        height: 180,
                        child: Center(child: Icon(Icons.broken_image, size: 50)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        recipe.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}