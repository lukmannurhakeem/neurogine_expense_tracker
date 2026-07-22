import 'package:apps_expense_tracker/model/expense_model.dart';
import 'package:apps_expense_tracker/service/local_storage_service.dart';
import 'package:flutter/material.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];
  bool _isInitialized = false;
  bool _isSaving = false;
  String? _deletingId;

  List<Expense> get expenses {
    final sorted = List<Expense>.from(_expenses);
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted;
  }

  bool get isInitialized => _isInitialized;
  bool get isSaving => _isSaving;
  String? get deletingId => _deletingId;
  bool isDeleting(String id) => _deletingId == id;

  double get totalAmount =>
      _expenses.fold(0.0, (sum, expense) => sum + expense.amount);

  Future<void> init() async {
    final stored = LocalStorageService.getJsonList(LocalStorageConstant.expenses);
    _expenses
      ..clear()
      ..addAll(stored.map(Expense.fromJson));
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    required DateTime date,
  }) async {
    _isSaving = true;
    notifyListeners();

    try {
      final expense = Expense(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        amount: amount,
        date: date,
      );
      _expenses.add(expense);
      await _persist();
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  Future<void> deleteExpense(String id) async {
    _deletingId = id;
    notifyListeners();

    try {
      _expenses.removeWhere((expense) => expense.id == id);
      await _persist();
    } finally {
      _deletingId = null;
      notifyListeners();
    }
  }

  Future<void> _persist() async {
    await LocalStorageService.setJsonList(
      LocalStorageConstant.expenses,
      _expenses.map((expense) => expense.toJson()).toList(),
    );
  }
}