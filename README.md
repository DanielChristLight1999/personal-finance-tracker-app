# Personal Finance Tracker

A mobile personal-finance application with a Flutter client and a NestJS REST API for tracking income, expenses, balances, and transaction history.

> Built as a take-home assignment with a deliberately lightweight backend. The API uses in-memory storage so the project can be started without database setup.

## Architecture

~~~text
Flutter Mobile → NestJS REST API → In-memory transaction service
~~~

## Features
- Income and expense tracking
- Transaction creation, editing, and deletion
- Transaction detail view
- Income / expense filtering
- Balance and summary calculations
- Pull-to-refresh
- Form validation
- REST API integration

## Technology
| Layer | Technology |
|---|---|
| Mobile | Flutter / Dart |
| State management | Provider / ChangeNotifier |
| API | NestJS / TypeScript |
| HTTP | `http` package |
| Storage | In-memory service |

## API
| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/transactions` | List transactions |
| POST | `/transactions` | Create transaction |
| GET | `/transactions/:id` | Retrieve transaction |
| PATCH | `/transactions/:id` | Update transaction |
| DELETE | `/transactions/:id` | Delete transaction |
| GET | `/summary` | Income, expenses, and balance |

## Application Screens
1. **Home** — summary, filters, and transaction list
2. **Add / Edit** — validated transaction form
3. **Detail** — transaction information with edit/delete actions

## Engineering Decisions

### Provider for state management
The application has a relatively small shared state surface, so Provider + ChangeNotifier keeps business state separate from UI without introducing unnecessary architecture.

### Shared create/edit form
The transaction form accepts an optional transaction and pre-populates fields when editing. This avoids duplicating validation and form behavior.

### `http` instead of Dio
The project only requires a small number of REST operations, making the lighter `http` package sufficient for the scope.

### In-memory persistence
The assignment allowed in-memory storage. Keeping the service simple made the project easy to run and focused the implementation on API design and mobile integration.

## Running Locally
### Backend
~~~bash
cd backend
npm install
npm run start:dev
~~~
The API runs on `http://localhost:3000`.

### Flutter
~~~bash
cd frontend
flutter pub get
flutter run
~~~
Android emulators typically reach the host API through `http://10.0.2.2:3000`.

## Production Improvements
- Persistent SQLite/PostgreSQL storage
- Automated backend and widget tests
- Pagination for larger transaction histories
- Search and sorting
- Offline caching
- Dark-mode preference persistence
- CI validation
- More resilient edit/detail synchronization

## What This Demonstrates
This project is a compact example of **mobile + API integration**, separation between UI and application state, REST API design, validation, and pragmatic engineering trade-offs.