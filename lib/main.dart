import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/screens/dashboard_screen.dart';

void main() {
  // Ensure Flutter bindings are initialized before database interactions
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    // ProviderScope stores the state of all our Riverpod providers
    const ProviderScope(
      child: SmartFridgeApp(),
    ),
  );
}

class SmartFridgeApp extends StatelessWidget {
  const SmartFridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartFridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}