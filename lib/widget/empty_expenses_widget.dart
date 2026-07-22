
import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:flutter/material.dart';

class EmptyExpensesWidget extends StatelessWidget {
  const EmptyExpensesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: context.spacing.paddingL,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: context.colors.onBackground.withValues(alpha: 0.3),
            ),
            context.vM,
            Text(
              'No expenses yet',
              style: context.topology.textTheme.titleMedium?.copyWith(
                color: context.colors.onBackground,
              ),
            ),
            context.vXs,
            Text(
              'Tap "Add Expense" to record your first expense.',
              textAlign: TextAlign.center,
              style: context.topology.textTheme.bodyMedium?.copyWith(
                color: context.colors.onBackground.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}