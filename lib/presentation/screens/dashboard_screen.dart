import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../logic/providers/fridge_provider.dart';
import '../widgets/add_item_dialog.dart';
import 'recipe_screen.dart'; // Added missing import for recipe screen navigation

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  // Helper method to determine the color badge based on expiration urgency
  Color _getExpiryColor(int daysLeft) {
    if (daysLeft <= 0) return Colors.red.shade700; // Expired
    if (daysLeft <= 3) return Colors.orange.shade700; // Expiring soon
    return Colors.green.shade700; // Fresh
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the fridgeProvider. Whenever the list updates, this widget rebuilds automatically.
    final fridgeItems = ref.watch(fridgeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Smart Fridge 🥦'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      // Added Navigation Drawer to link directly to your Recipe Recommendation Tool
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: const Text(
                'SmartFridge Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.kitchen),
              title: const Text('My Fridge Inventory'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.restaurant_menu),
              title: const Text('Find Recipes'),
              onTap: () {
                Navigator.pop(context); // Close drawer frame
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RecipeScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: fridgeItems.isEmpty
          ? const Center(
              child: Text(
                'Your fridge is empty!\nTap the + button to add food.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: fridgeItems.length,
              itemBuilder: (context, index) {
                final item = fridgeItems[index];
                final daysLeft = item.daysRemaining;
                final expiryColor = _getExpiryColor(daysLeft);

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: expiryColor.withOpacity(0.2),
                      child: Icon(Icons.fastfood, color: expiryColor),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Expires: ${DateFormat('yyyy-MM-dd').format(item.expiryDate)} '
                      '(${daysLeft <= 0 ? "Expired" : "$daysLeft days left"})',
                      style: TextStyle(color: expiryColor),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        // Fixed: Added non-null assertion (!) to item.id
                        ref.read(fridgeProvider.notifier).removeItem(item.id!);
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${item.name} removed.')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AddItemDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}