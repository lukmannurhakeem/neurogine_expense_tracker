import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:apps_expense_tracker/extension/date_format_extension.dart';
import 'package:apps_expense_tracker/model/expense_model.dart';
import 'package:apps_expense_tracker/provider/expense_provider.dart';
import 'package:apps_expense_tracker/route/app_routes.dart';
import 'package:apps_expense_tracker/screen/add_expense_screen.dart';
import 'package:apps_expense_tracker/service/navigation_service.dart';
import 'package:apps_expense_tracker/widget/empty_expenses_widget.dart';
import 'package:apps_expense_tracker/widget/expense_tile_widget.dart';
import 'package:apps_expense_tracker/widget/total_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();

    if (!expenseProvider.isInitialized) {
      return Scaffold(
        backgroundColor: context.colors.background,
        body: context.loadingIndicator,
      );
    }

    final expenses = expenseProvider.expenses;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Expense Tracker',
          style: context.topology.textTheme.titleLarge?.copyWith(
            color: context.colors.onPrimary,
          ),
        ),
        backgroundColor: context.colors.primary,
        elevation: 0,
      ),
      body: Column(
        children: [
          TotalCard(total: expenseProvider.totalAmount),
          Expanded(
            child: expenses.isEmpty
                ? const EmptyExpensesWidget()
                : Stack(
              children: [
                ListView.separated(
                  padding: context.spacing.paddingM,
                  itemCount: expenses.length,
                  separatorBuilder: (_, __) => context.vS,
                  itemBuilder: (context, index) {
                    final expense = expenses[index];
                    final isDeleting = expenseProvider.isDeleting(expense.id);

                    return Opacity(
                      opacity: isDeleting ? 0.4 : 1.0,
                      child: IgnorePointer(
                        ignoring: isDeleting,
                        child: ExpenseTileWidget(
                          expense: expense,
                          onDelete: () async {
                            await context.read<ExpenseProvider>().deleteExpense(expense.id);
                            if (context.mounted) {
                              context.showSuccessSnackbar('Expense deleted');
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
                if (expenseProvider.deletingId != null) context.loadingIndicator,
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: context.colors.primary,
        foregroundColor: context.colors.onPrimary,
        icon: const Icon(Icons.add),
        label: Text('Add Expense', style: context.topology.textTheme.bodySmall),
        onPressed: () => NavigationService().navigateTo(
          AppRoutes.addExpenseScreen,
          transition: NavTransition.slideRight
        )
      ),
    );
  }
}