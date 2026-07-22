
import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:apps_expense_tracker/extension/date_format_extension.dart';
import 'package:apps_expense_tracker/model/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpenseTileWidget extends StatelessWidget {
  final Expense expense;
  final VoidCallback onDelete;

  const ExpenseTileWidget({required this.expense, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: 'RM ');

    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: context.spacing.horizontalM,
        margin: EdgeInsets.symmetric(vertical: context.spacing.xxs),
        decoration: BoxDecoration(
          color: context.colors.error,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.delete, color: context.colors.onError),
      ),
      onDismissed: (_) => onDelete(),
      child: Container(
        padding: context.spacing.paddingM,
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: context.colors.primary.withValues(alpha: 0.1),
              child: Icon(Icons.receipt, color: context.colors.primary),
            ),
            context.hM,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    style: context.topology.textTheme.titleSmall?.copyWith(
                      color: context.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  context.vXxs,
                  Text(
                    expense.date.formatFullDate,
                    style: context.topology.textTheme.bodySmall?.copyWith(
                      color: context.colors.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              currencyFormat.format(expense.amount),
              style: context.topology.textTheme.titleSmall?.copyWith(
                color: context.colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
