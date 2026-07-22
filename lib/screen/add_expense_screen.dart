import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:apps_expense_tracker/extension/date_format_extension.dart';
import 'package:apps_expense_tracker/provider/expense_provider.dart';
import 'package:apps_expense_tracker/service/navigation_service.dart';
import 'package:apps_expense_tracker/widget/common_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _saveExpense() async {
    if (!_formKey.currentState!.validate()) return;

    await context.read<ExpenseProvider>().addExpense(
      title: _titleController.text.trim(),
      amount: double.parse(_amountController.text.trim()),
      date: _selectedDate,
    );

    if (!mounted) return;
    context.showSuccessSnackbar('Expense added');
    NavigationService().goBack();
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = context.watch<ExpenseProvider>().isSaving;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: Text(
          'Add Expense',
          style: context.topology.textTheme.titleLarge?.copyWith(
            color: context.colors.onPrimary,
          ),
        ),
        backgroundColor: context.colors.primary,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: context.spacing.paddingM,
            child: CommonForm(
              formKey: _formKey,
              isSubmitting: isSaving,
              onSubmit: _saveExpense,
              submitLabel: 'Save Expense',
              fields: [
                CommonFormField(
                  controller: _titleController,
                  label: 'Title',
                  hint: 'e.g. Groceries',
                  prefixIcon: Icons.title,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                CommonFormField(
                  controller: _amountController,
                  label: 'Amount',
                  hint: 'e.g. 25.50',
                  prefixIcon: Icons.attach_money,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter an amount';
                    }
                    final amount = double.tryParse(value.trim());
                    if (amount == null) return 'Please enter a valid number';
                    if (amount <= 0) return 'Amount must be greater than zero';
                    return null;
                  },
                ),
                CommonPickerField(
                  label: 'Date',
                  value: _selectedDate.formatFullDate,
                  prefixIcon: Icons.calendar_today,
                  onTap: _pickDate,
                ),
              ],
            ),
          ),
          if (isSaving)
            Container(
              color: Colors.black.withValues(alpha: 0.05),
              child: context.loadingIndicator,
            ),
        ],
      ),
    );
  }
}