import 'package:flutter/material.dart';

/// Supported transition animations.
/// Kept for compatibility if you want to extend it later.
enum NavTransition {
  none,
  fade,
  slideRight,
  slideUp,
  scale,
}

class NavigationService {
  NavigationService._internal();

  static final NavigationService _instance = NavigationService._internal();

  factory NavigationService() => _instance;

  final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  final List<String> _navigationHistory = [];

  String? get currentRoute =>
      _navigationHistory.isNotEmpty ? _navigationHistory.last : null;

  List<String> get navigationHistory =>
      List.unmodifiable(_navigationHistory);

  /// Push a named route
  Future<T?> navigateTo<T extends Object?>(
      String routeName, {
        Object? arguments,
        NavTransition transition = NavTransition.slideRight,
      }) {
    _navigationHistory.add(routeName);

    return navigatorKey.currentState!.pushNamed<T>(
      routeName,
      arguments: arguments,
    );
  }

  /// Replace current route
  Future<T?> replaceTo<T extends Object?, TO extends Object?>(
      String routeName, {
        Object? arguments,
        NavTransition transition = NavTransition.slideRight,
      }) {
    if (_navigationHistory.isNotEmpty) {
      _navigationHistory.removeLast();
    }

    _navigationHistory.add(routeName);

    return navigatorKey.currentState!.pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
    );
  }

  /// Remove all previous routes
  Future<T?> navigateToAndRemoveUntil<T extends Object?>(
      String routeName, {
        Object? arguments,
        NavTransition transition = NavTransition.slideRight,
      }) {
    _navigationHistory
      ..clear()
      ..add(routeName);

    return navigatorKey.currentState!.pushNamedAndRemoveUntil<T>(
      routeName,
          (route) => false,
      arguments: arguments,
    );
  }

  /// Remove routes until a specific route
  Future<T?> navigateToAndRemoveUntilRoute<T extends Object?>(
      String routeName,
      String untilRouteName, {
        Object? arguments,
        NavTransition transition = NavTransition.slideRight,
      }) {
    while (_navigationHistory.isNotEmpty &&
        _navigationHistory.last != untilRouteName) {
      _navigationHistory.removeLast();
    }

    _navigationHistory.add(routeName);

    return navigatorKey.currentState!.pushNamedAndRemoveUntil<T>(
      routeName,
      ModalRoute.withName(untilRouteName),
      arguments: arguments,
    );
  }

  void goBack<T extends Object?>([T? result]) {
    if (_navigationHistory.isNotEmpty) {
      _navigationHistory.removeLast();
    }

    navigatorKey.currentState!.pop(result);
  }

  bool canGoBack() {
    return navigatorKey.currentState?.canPop() ?? false;
  }

  void goBackToRoute(String routeName) {
    while (_navigationHistory.isNotEmpty &&
        _navigationHistory.last != routeName) {
      _navigationHistory.removeLast();
    }

    navigatorKey.currentState!.popUntil(
      ModalRoute.withName(routeName),
    );
  }
}