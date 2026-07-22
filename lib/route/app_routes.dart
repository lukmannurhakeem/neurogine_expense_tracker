import 'package:apps_expense_tracker/screen/add_expense_screen.dart';
import 'package:apps_expense_tracker/screen/home_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String homeScreen = '/homeScreen';
  static const String addExpenseScreen = '/addExpenseScreen';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeScreen:
        return MaterialPageRoute(
            builder: (_) => const HomeScreen(),
            settings: settings
        );

      case addExpenseScreen:
        return MaterialPageRoute(
            builder: (_) => const AddExpenseScreen(),
            settings: settings
        );

      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Route not found')),
          ),
          settings: settings,
        );
    }
  }
}