# Personal Finance Tracker — Flutter App

A mobile app for tracking personal income and expenses. Connects to the companion NestJS backend.

## Getting Started

### Prerequisites

- Flutter SDK 3.18+
- Android emulator or physical device (iOS simulator also works)
- Backend server running on `localhost:3000` (see `../backend/README.md`)

### Installation

```bash
cd frontend
flutter pub get
```

### Running the app

```bash
# Make sure the backend is running first
cd ../backend && npm run start:dev

# Then run the Flutter app
cd ../frontend && flutter run
```

### API Base URL

The app points to `http://10.0.2.2:3000` by default, which maps to the host machine's `localhost` from the Android emulator.

To change this, update the `baseUrl` constant in `lib/services/api_service.dart`:

- **Android emulator:** `http://10.0.2.2:3000` (default)
- **iOS simulator:** `http://localhost:3000`
- **Physical device:** `http://<your-machine-ip>:3000`

## App Structure

```
lib/
├── main.dart                              # Entry point, Provider setup
├── models/
│   └── transaction.dart                   # Transaction + TransactionSummary models
├── services/
│   └── api_service.dart                   # REST API client
├── providers/
│   └── transaction_provider.dart          # State management (ChangeNotifier)
├── screens/
│   ├── transactions_screen.dart           # Home: summary, filters, transaction list
│   ├── add_transaction_screen.dart        # Create or edit a transaction
│   └── transaction_detail_screen.dart     # View details, edit, delete
└── widgets/
    └── transaction_item.dart              # Reusable list item widget
```

## Screens

### Transactions Screen (Home)

- Summary card showing net balance, total income, and total expenses
- Filter chips (All / Income / Expense)
- Pull-to-refresh transaction list, sorted newest first
- FAB to add a new transaction
- Handles loading, error, and empty states

### Add / Edit Transaction Screen

- Shared form for creating and editing transactions
- Segmented button to toggle income/expense
- Validation on all required fields, date picker, optional note
- Loading indicator while saving, errors shown via snackbar

### Transaction Detail Screen

- Displays all transaction fields
- Edit button in the AppBar opens the form pre-filled
- Delete button with confirmation dialog
