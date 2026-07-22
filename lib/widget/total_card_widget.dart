import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TotalCard extends StatelessWidget {
  final double total;

  const TotalCard({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: 'RM ');
    return Container(
      width: double.infinity,
      margin: context.spacing.paddingM,
      padding: context.spacing.paddingL,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Spent',
            style: context.topology.textTheme.bodyMedium?.copyWith(
              color: context.colors.onPrimary.withValues(alpha: 0.8),
            ),
          ),
          context.vXs,
          Text(
            currencyFormat.format(total),
            style: context.topology.textTheme.headlineSmall?.copyWith(
              color: context.colors.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}