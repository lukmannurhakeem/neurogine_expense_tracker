// lib/main.dart
import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:apps_expense_tracker/provider/expense_provider.dart';
import 'package:apps_expense_tracker/provider/theme_provider.dart';
import 'package:apps_expense_tracker/route/app_routes.dart';
import 'package:apps_expense_tracker/service/local_storage_service.dart';
import 'package:apps_expense_tracker/service/navigation_service.dart';
import 'package:apps_expense_tracker/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..init()),
        ChangeNotifierProvider(create: (_) => ExpenseProvider()..init()),
      ],
      child: Builder(
        builder: (context) {
          return MaterialApp(
            title: 'Expense Tracker',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: context.watch<ThemeProvider>().themeMode,
            navigatorKey: NavigationService().navigatorKey,
            initialRoute: AppRoutes.homeScreen,
            onGenerateRoute: AppRoutes.generateRoute,
            navigatorObservers: [NavigatorObserver()],
          );
        },
      ),
    );
  }
}