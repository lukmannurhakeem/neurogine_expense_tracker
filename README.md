# Expense Tracker

A simple Flutter expense tracker. Add expenses with a title, amount, and date;
view them in a list with a running total. Data persists locally, so it's still
there after a restart.

## Features

- Add a new expense (title, amount, date)
- View all expenses in a list, sorted by most recent
- Swipe to delete an expense
- Running total of all spending
- Data persisted locally via `shared_preferences` (survives app restart)
- Light/dark theme support

## Screens

| Screen | Description |
| --- | --- |
| `HomeScreen` | Lists all expenses with total spent, swipe-to-delete, and a FAB to add a new expense |
| `AddExpenseScreen` | Form to enter title, amount, and date, with validation |

## Getting Started

This project uses [FVM](https://fvm.app/) to pin the Flutter SDK version.

```bash
# Install dependencies
fvm flutter pub get

# Run the app
fvm flutter run
```

If you don't use FVM, drop `fvm` from the commands above and use your global
`flutter` install instead.

## Project Structure

```
lib/
├── main.dart                     # App entry point, providers, theme, routing
├── model/
│   └── expense_model.dart        # Expense data model (toJson/fromJson/copyWith)
├── provider/
│   ├── expense_provider.dart     # Expense state: add/delete/list/total + persistence
│   └── theme_provider.dart       # Light/dark theme state
├── screen/
│   ├── home_screen.dart          # Expense list screen
│   └── add_expense_screen.dart   # Add expense form screen
├── service/
│   ├── local_storage_service.dart # SharedPreferences wrapper (get/set string/int/json/etc.)
│   └── navigation_service.dart    # Global navigator key + named-route helpers
└── extension/
    └── app_context_extension.dart # `context.colors` / `context.spacing` / `context.topology`
                                     # theming, responsive helpers, and snackbar shortcuts
```

## Architecture

- **State management:** `provider` (`ChangeNotifier` + `MultiProvider`), registered
  in `main.dart` and consumed via `context.watch` / `context.read`.
- **Persistence:** `LocalStorageService` wraps `shared_preferences` and exposes
  typed helpers, including `getJsonList` / `setJsonList` used by `ExpenseProvider`
  to store the expense list as JSON.
- **Theming:** `AppColors`, `AppSpacing`, and `AppTopology` are exposed through
  the `context.colors` / `context.spacing` / `context.topology` extension getters
  on `BuildContext`, so screens stay free of hardcoded colors/spacing.

## Data Model

```dart
class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
}
```

Expenses are stored as a JSON list under the `expenses` key in
`SharedPreferences` and reloaded on app start via `ExpenseProvider.init()`.

## Dependencies

| Package | Purpose |
| --- | --- |
| `provider` | State management |
| `shared_preferences` | Local persistence |
| `google_fonts` | Typography |
| `intl` | Date and currency formatting |