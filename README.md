# Personal Finance Tracker

A mobile app + REST API for tracking personal income and expenses. Built as a take-home assignment.

- **Backend:** NestJS (TypeScript) with in-memory storage
- **Frontend:** Flutter (Dart) with Provider for state management

## Running the project

### 1. Start the backend

```bash
cd backend
npm install
npm run start:dev
```

The API starts on `http://localhost:3000`. No database — data lives in memory and resets when the server restarts.

### 2. Run the Flutter app

```bash
cd frontend
flutter pub get
flutter run
```

> **Note:** The app defaults to `http://10.0.2.2:3000` (Android emulator → host machine). If you're using an iOS simulator, change `baseUrl` in `lib/services/api_service.dart` to `http://localhost:3000`.

## API Endpoints

| Method   | Endpoint            | Description                |
| -------- | ------------------- | -------------------------- |
| `GET`    | `/transactions`     | List all transactions      |
| `POST`   | `/transactions`     | Create a new transaction   |
| `GET`    | `/transactions/:id` | Get a single transaction   |
| `PATCH`  | `/transactions/:id` | Update any fields          |
| `DELETE` | `/transactions/:id` | Delete a transaction       |
| `GET`    | `/summary`          | Income, expenses, balance  |

## App Screens

1. **Home** — Summary card, filter chips (All/Income/Expense), pull-to-refresh transaction list
2. **Add / Edit** — Form with validation, segmented type toggle, date picker
3. **Detail** — Full transaction view with edit and delete actions

## Decisions and Trade-offs

**State management — Provider + ChangeNotifier.** This is the simplest option that still separates business logic from UI. The app has one shared piece of state (transactions + summary), so Provider handles it cleanly without the boilerplate of Bloc or the learning curve of Riverpod. It's also the approach recommended in the Flutter docs for apps of this complexity.

**`http` package instead of Dio.** Dio is more feature-rich (interceptors, cancel tokens, etc.), but `http` does everything this app needs with fewer dependencies. For six REST calls, it's the right level of abstraction.

**Reused form screen for create and edit.** Rather than building a separate edit screen, the `AddTransactionScreen` accepts an optional `Transaction` and pre-fills the fields when editing. This keeps the screen count at three and avoids duplicating validation logic.

**Navigator instead of GoRouter.** With only three screens and no deep linking requirements, plain `Navigator.push` is straightforward and avoids adding a routing package. GoRouter would be a better fit if the app grew or needed URL-based navigation.

**In-memory storage on the backend.** The spec allows it, so I kept it simple — no database setup, no ORM, no migrations. The trade-off is obviously that data doesn't persist, but it keeps the focus on the API layer and makes the project trivial to spin up.

**Summary as a separate top-level route (`/summary`).** The spec lists it outside the `/transactions` group, so I gave it its own controller. It still shares the same service instance under the hood.

**After editing, the app navigates back to the home screen** rather than staying on the detail screen. This avoids showing stale data (the detail screen holds the original transaction object). A more polished solution would re-fetch the single transaction and stay on the detail view, but for this scope, popping back to the refreshed list is simpler and predictable.

## What I'd improve with more time

- **Tests.** Unit tests for the backend service, widget tests for the Flutter forms, and an integration test for the full create → view → edit → delete flow.
- **Persistent storage.** Swap in-memory for SQLite or PostgreSQL. The service layer is already isolated, so this would mostly be a provider/repository change.
- **Pagination.** The transaction list fetches everything at once. For real usage, cursor- or offset-based pagination with lazy loading would be necessary.
- **Search and sorting options.** Let users search by title or filter by category, and choose sort order.
- **Dark mode.** The Material 3 theme supports it — just needs a theme toggle and persisted preference.
- **Better offline handling.** Cache the last-fetched data locally so the app isn't blank when the server is unreachable.
- **Edit from detail without popping.** Re-fetch the updated transaction so the user can stay on the detail screen after editing.
- **CI pipeline.** Run `flutter analyze`, `flutter test`, and `npm test` on every push.
