import 'package:apps_expense_tracker/extension/app_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A single reusable text field styled consistently with the app theme.
///
/// Wraps [TextFormField] and pulls its decoration from [AppContextExtension]
/// so every form field in the app looks and behaves the same way.
class CommonFormField extends StatelessWidget {
  const CommonFormField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.maxLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.inputFormatters,
    this.validator,
    this.autovalidateMode,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final int maxLines;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : maxLines,
      enabled: enabled,
      readOnly: readOnly,
      onTap: onTap,
      inputFormatters: inputFormatters,
      validator: validator,
      autovalidateMode: autovalidateMode,
      style: context.topology.textTheme.bodyMedium?.copyWith(
        color: context.colors.onSurface,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: context.topology.textTheme.titleSmall?.copyWith(
          color: context.colors.onSurface.withValues(alpha: 0.7),
        ),
        hintStyle: context.topology.textTheme.bodySmall?.copyWith(
          color: context.colors.onSurface.withValues(alpha: 0.4),
        ),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: context.colors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.colors.divider.withValues(alpha: 0.5)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.colors.divider.withValues(alpha: 0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.colors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.colors.error),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: context.spacing.m,
          vertical: context.spacing.m,
        ),
      ),
    );
  }
}

/// A read-only field styled like [CommonFormField] but meant to open a
/// picker (date picker, dropdown sheet, dialog, etc.) via [onTap] instead
/// of accepting direct keyboard input.
class CommonPickerField extends StatelessWidget {
  const CommonPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.prefixIcon,
    this.enabled = true,
  });

  final String label;
  final String value;
  final VoidCallback onTap;
  final IconData? prefixIcon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: context.topology.textTheme.titleSmall?.copyWith(
            color: context.colors.onSurface.withValues(alpha: 0.7),
          ),
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
          filled: true,
          fillColor: context.colors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: context.colors.divider.withValues(alpha: 0.5)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: context.spacing.m,
            vertical: context.spacing.m,
          ),
        ),
        child: Text(
          value,
          style: context.topology.textTheme.bodyLarge?.copyWith(
            color: context.colors.onSurface,
          ),
        ),
      ),
    );
  }
}

/// A generic form scaffold: wraps [Form], lays out [fields] with consistent
/// spacing, and renders a submit button with a built-in loading state.
///
/// Usage:
/// ```dart
/// CommonForm(
///   formKey: _formKey,
///   fields: [CommonFormField(...), CommonFormField(...)],
///   submitLabel: 'Save Expense',
///   isSubmitting: _isSaving,
///   onSubmit: _saveExpense,
/// )
/// ```
class CommonForm extends StatelessWidget {
  const CommonForm({
    super.key,
    required this.formKey,
    required this.fields,
    required this.submitLabel,
    required this.onSubmit,
    this.isSubmitting = false,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  final GlobalKey<FormState> formKey;
  final List<Widget> fields;
  final String submitLabel;
  final VoidCallback onSubmit;
  final bool isSubmitting;
  final AutovalidateMode autovalidateMode;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: autovalidateMode,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final field in fields) ...[
            field,
            context.vM,
          ],
          context.vS,
          ElevatedButton(
            onPressed: isSubmitting ? null : onSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              foregroundColor: context.colors.onPrimary,
              padding: EdgeInsets.symmetric(vertical: context.spacing.m),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: isSubmitting
                ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(context.colors.onPrimary),
              ),
            )
                : Text(submitLabel),
          ),
        ],
      ),
    );
  }
}