# Personal Finance Tracker — Backend

A simple REST API for tracking personal income and expenses. Built with [NestJS](https://nestjs.com/).

All data is stored in memory — no database setup required. Data resets when the server restarts.

## Getting Started

### Prerequisites

- Node.js v18 or higher

### Installation

```bash
cd backend
npm install
```

### Running the server

```bash
# Development (with hot reload)
npm run start:dev

# Production
npm run build
npm run start:prod
```

The server runs on `http://localhost:3000` by default.

## API Endpoints

### Transactions

| Method   | Endpoint            | Description              |
| -------- | ------------------- | ------------------------ |
| `GET`    | `/transactions`     | List all transactions    |
| `POST`   | `/transactions`     | Create a new transaction |
| `GET`    | `/transactions/:id` | Get a single transaction |
| `PATCH`  | `/transactions/:id` | Update any fields        |
| `DELETE` | `/transactions/:id` | Delete a transaction     |

### Summary

| Method | Endpoint   | Description                               |
| ------ | ---------- | ----------------------------------------- |
| `GET`  | `/summary` | Total income, total expenses, net balance |

### Transaction Shape

```json
{
  "id": "uuid (auto-generated)",
  "title": "Groceries",
  "amount": 54.30,
  "type": "income | expense",
  "category": "Food",
  "date": "2026-02-19T00:00:00.000Z",
  "note": "optional"
}
```

- `amount` must be a positive number
- `type` must be either `"income"` or `"expense"`
- `date` must be a valid ISO 8601 string
- `note` is optional; all other fields are required

### Example: Create a Transaction

```bash
curl -X POST http://localhost:3000/transactions \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Freelance payment",
    "amount": 1200,
    "type": "income",
    "category": "Work",
    "date": "2026-02-19T00:00:00.000Z"
  }'
```

## Available Scripts

```bash
npm run start:dev    # Dev server with file watching
npm run build        # Compile to dist/
npm run start:prod   # Run compiled output
npm run lint         # Lint and auto-fix
npm run test         # Unit tests
```
